#!/usr/bin/env ruby

require 'digest'
require 'pathname'

root = Pathname.new(Dir.pwd)
input_file = root.join('.docker_build_input')

abort 'Missing .docker_build_input' unless input_file.file?

# Read and parse build inputs.
build_inputs = input_file.readlines.map(&:strip).reject do |line|
  line.empty? || line.start_with?('#')
end

files = []

build_inputs.each do |input|
  path = root.join(input)

  if path.file?
    files << path
  elsif path.directory?
    files.concat(path.glob('**/*').select(&:file?))
  else
    abort "Docker build input not found: #{input}"
  end
end

# Remove duplicates and sort for deterministic hashing.
files = files.uniq.sort_by do |file|
  file.relative_path_from(root).to_s
end

digest = Digest::SHA256.new

# Include the input configuration itself in the hash.
digest.update(input_file.binread)
digest.update("\0")

files.each do |file|
  relative_path = file.relative_path_from(root).to_s

  digest.update(relative_path)
  digest.update("\0")
  digest.update(file.binread)
  digest.update("\0")
end

hash = digest.hexdigest

# Write GitHub Actions output if available.
if ENV['GITHUB_OUTPUT']
  File.open(ENV['GITHUB_OUTPUT'], 'a') do |f|
    f.puts "hash=#{hash}"
  end
end

puts hash
