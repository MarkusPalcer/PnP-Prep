# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-53

fixture 'Title Scaling Twelve Point' do
  file '52-title-scaling-twelve-point.tex'
  build_timeout "1m"

  test 'The 10 pt base is independent of the document default and long text shrinks above 7 pt.' do
    expect(generated_pdf.pages.count).to eq(6)
    expect(log.scan('TWELVE-DOC-TITLE-BASE:10pt').size).to eq(2)
    factors = log.scan(/TWELVE-DOC-TITLE-FACTOR-\d+:([\d.]+)/).flatten.map(&:to_f)
    expect(factors.length).to eq(3)
    expect(factors[0]).to be_between(0.7, 1.0)
    expect(factors[1]).to be_between(0.7, factors[0])
    expect(factors[2]).to be_within(0.0001).of(15.0 / 21.0)
    [0, 2].each do |index|
      processor = HexaPDF::Content::SmartTextExtractor::TextRunProcessor.new
      generated_pdf.pages[index].process_contents(processor)
      expect(processor.text_runs.map(&:string).join).to include('M' * 45)
    end
    [1, 3, 5].each { |index| expect(generated_pdf.pages[index].text_lines).to be_empty }
  end
end
