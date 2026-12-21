# frozen_string_literal: true

require 'rake/clean'
require 'pathname'
require 'bundler/setup'
require 'latextesting'

CLEAN.include('**/*.aux',
              '**/*.log',
              '**/*.out',
              '**/*.toc',
              '**/*.synctex.gz',
              '**/*.fls',
              '**/*.fdb_latexmk',
              '**/*.pdf',
              '**/*.dvi',
              '**/*.toc')

PROJECT_ROOT = Pathname(__dir__).realpath.freeze
OUT_DIR = PROJECT_ROOT.join('out').freeze
TEST_OPTIONS = {
  out_folder: OUT_DIR,
  output: :short,
  summary: true,
  failures: true,
  junit_report: OUT_DIR.join('testresults.xml')
}.tap do |options|
  options[:user_interaction] = true if ENV.key?('MANUAL_TESTS')
end.freeze

directory OUT_DIR.join('doc')

CLASSES = Dir[PROJECT_ROOT.join('tex', '*', '*.cls')].freeze
PACKAGES = Dir[PROJECT_ROOT.join('text', '**', '*.sty')].freeze
CLASS_SUPPORT = Dir[PROJECT_ROOT.join('tex', 'latex', 'pnpcards', '*.sty')].freeze

Dir[PROJECT_ROOT.join('doc', '**', 'Readme.tex')].each do |file|
  out_path = OUT_DIR.join(Pathname(file) \
                    .expand_path.relative_path_from(PROJECT_ROOT)) \
                    .sub_ext('.pdf')

  directory out_path.dirname.to_s

  file out_path => [out_path.dirname.to_s, file.to_s] + CLASSES + PACKAGES + CLASS_SUPPORT do
    build file, out_path
  end

  task doc: [out_path.to_s]
end

desc 'Generates the documentation'
task doc: CLASSES + PACKAGES + CLASS_SUPPORT

task_name_for = lambda do |name, used_names|
  base = name.to_s.downcase.gsub(/[^a-z0-9_-]+/, '_').gsub(/\A[-_]+|[-_]+\z/, '')
  base = 'unnamed' if base.empty?

  candidate = base
  suffix = 2
  while used_names.key?(candidate)
    candidate = "#{base}_#{suffix}"
    suffix += 1
  end
  used_names[candidate] = true
  candidate
end

fixtures = LatexTesting.scan(
  PROJECT_ROOT.join('test'),
  project_root: PROJECT_ROOT,
  output_dir: OUT_DIR,
  build_callback: LatexTesting::BuildCallbacks.method(:latexmk)
)

run_tests = lambda do |selected_tests, **selection|
  LatexTesting.run(TEST_OPTIONS, **selection)
  failed_tests = selected_tests.select { |test_case| test_case.result == :failed }
  abort unless failed_tests.empty?
end

desc 'Runs all tests'
task :test do
  run_tests.call(fixtures.flat_map(&:tests))
end

namespace :test do
  used_fixture_names = {}
  fixtures.each do |fixture|
    fixture_task_name = task_name_for.call(fixture.name, used_fixture_names)

    desc "Runs the #{fixture.name} fixture"
    task fixture_task_name do
      run_tests.call(fixture.tests, fixture: fixture)
    end

    namespace fixture_task_name do
      used_test_names = {}
      fixture.tests.each do |test_case|
        test_task_name = task_name_for.call(test_case.name, used_test_names)

        desc "Runs the #{test_case.name} test"
        task test_task_name do
          run_tests.call([test_case], fixture: fixture, test: test_case)
        end
      end
    end
  end
end

namespace :bundle do
  desc 'Unset frozen flag and install gems (run when Gemfile changes; commit Gemfile.lock afterward)'
  task :install do
    sh 'bundle config unset frozen'
    sh 'bundle install'
    begin
      Dir.chdir('gems/latextesting') do
        sh 'bundle config unset frozen'
        sh 'bundle install'
      end
    ensure
      sh 'bundle config set frozen true'
      Dir.chdir('gems/latextesting') do
        sh 'bundle config set frozen true'
      end
    end
    puts 'Remember to commit the updated Gemfile.lock so docker compose build stays correct.'
  end
end
