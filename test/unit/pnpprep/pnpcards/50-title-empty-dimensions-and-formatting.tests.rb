# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-51

fixture 'Title Empty Dimensions And Formatting' do
  file '50-title-empty-dimensions-and-formatting.tex'
  build_timeout "1m"

  test 'Empty titles stay empty and one-dimensional and formatted titles scale safely.' do
    expect(generated_pdf.pages.count).to eq(10)
    dimensions = log.scan(/TITLE-EDGE-DIMS-(\d+):([\d.]+pt):([\d.]+pt):([\d.]+pt)/).to_h do |index, width, height, depth|
      [index.to_i, [width.to_f, height.to_f, depth.to_f]]
    end
    expect(dimensions[1]).to eq([0.0, 0.0, 0.0])
    expect(dimensions[2]).to eq([0.0, 0.0, 0.0])
    expect(dimensions[3][0]).to eq(0.0)
    expect(dimensions[3][1] + dimensions[3][2]).to be_within(0.05 * 72.27 / 25.4).of(15.0 * 72.27 / 25.4)
    expect(dimensions[4][1] + dimensions[4][2]).to eq(0.0)
    expect(dimensions[5][0]).to be > 0.0
    expect(log).to include('TITLE-MACRO-EXECUTION-COUNT:1')
    expect(generated_pdf.pages[0].text_lines.map(&:text).join.gsub(/\s+/, '')).to include('EMPTYBODY')
    expect(generated_pdf.pages[2].text_lines.map(&:text).join.gsub(/\s+/, '')).to include('REF', 'EMPTYREFERENCEBODY')
    [[4, 'ZEROWIDTH'], [6, 'ZEROHEIGHT'], [8, 'FORMATTED']].each do |page_index, text|
      processor = HexaPDF::Content::SmartTextExtractor::TextRunProcessor.new
      generated_pdf.pages[page_index].process_contents(processor)
      expect(processor.text_runs.map(&:string).join.gsub(/\s+/, '')).to include(text)
    end
    [1, 3, 5, 7, 9].each { |page_index| expect(generated_pdf.pages[page_index].text_lines).to be_empty }
  end
end
