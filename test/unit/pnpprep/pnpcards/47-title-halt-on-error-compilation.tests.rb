# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-48

fixture 'Title Halt On Error Compilation' do
  file '47-title-exact-10-pt.tex'
  build_timeout "1m"

  test 'Ticket fixtures have the expected exit status with halt-on-error.' do
    positive = %w[18-title-boundaries 19-title-too-wide 20-title-too-wide-with-reference
                  21-title-too-high 22-title-too-high-with-reference 41-title-scaling
                  42-card-specific-title-scaling 47-title-exact-10-pt 48-title-exact-7-pt
                  50-title-empty-dimensions-and-formatting 51-title-rounded-box-bounds
                  52-title-scaling-twelve-point 53-title-tiny-dimensions]
    negative = {
      '43-title-below-minimum-reference-only' => 'horizontally',
      '44-title-below-minimum-width' => 'horizontally',
      '45-title-below-minimum-width-with-reference' => 'horizontally',
      '46-title-below-minimum-height' => 'vertically',
      '49-title-just-below-7-pt' => 'horizontally'
    }
    root = File.expand_path('../../../..', __dir__)
    env = { 'TEXINPUTS' => "#{File.join(root, 'tex/latex/pnpcards')}:" }
    Dir.mktmpdir('pnpcards-halt-', File.join(root, 'out')) do |directory|
      (positive + negative.keys).each do |name|
        source = File.join(__dir__, "#{name}.tex")
        output, status = Open3.capture2e(
          env, 'latexmk', '-pdf', '-interaction=nonstopmode', '-halt-on-error', "-outdir=#{directory}", source
        )
        expect([name, status.success?]).to eq([name, positive.include?(name)])
        next unless negative.key?(name)

        log_path = File.join(directory, "#{name}.log")
        expect(File.file?(log_path)).to be(true)
        log_content = File.file?(log_path) ? File.read(log_path) : output
        expect(log_content).to include('Package pnpcards Error:', 'Title requires less than 7 pt', "Cause: #{negative[name]}")
      end
    end
  end
end
