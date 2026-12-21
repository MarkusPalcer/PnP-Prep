# frozen_string_literal: true

def build_raw(latex_path, aux_dir)
  job_name = Pathname(latex_path).basename.sub_ext('')
  Dir.chdir(Pathname(latex_path).dirname) do
    system('latexmk', '-pdf', '-interaction=nonstopmode', '-shell-escape',
           '-synctex=0', "-outdir=#{aux_dir}", "-jobname=#{job_name}",
           latex_path, out: ENV['RAKE_VERBOSE'] ? $stdout : File::NULL,
                       err: ENV['RAKE_VERBOSE'] ? $stderr : File::NULL)
  end
  aux_dir.join("#{job_name}.pdf")
end

def copy_pdf(generated_pdf, target, verbose)
  return false unless File.exist?(generated_pdf)

  FileUtils.cp(generated_pdf, target)
  puts "#{target}: Success" if verbose
  true
end

def build(latex_path, target, verbose: true)
  aux_dir = Pathname('/tmp')
  FileUtils.rm_rf [target, target.sub_ext('.log')]
  puts "Building #{latex_path}..." if verbose

  generated_pdf = build_raw(latex_path, aux_dir)
  return target if copy_pdf(generated_pdf, target, verbose)

  generated_log = aux_dir.join("#{Pathname(latex_path).basename.sub_ext('')}.log")
  FileUtils.cp(generated_log, target.sub_ext('.log')) if generated_log.exist?
  raise "#{target}: Failure"
end
