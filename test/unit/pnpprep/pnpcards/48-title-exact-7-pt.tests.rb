# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-49

fixture 'Title Exact 7 pt' do
  file '48-title-exact-7-pt.tex'
  build_timeout "1m"

  test 'Exactly 7 pt remains valid and fills each available title width.' do
    expect(generated_pdf.pages.count).to eq(4)
    measured = log.scan(/EXACT-SEVEN-BOX-WIDTH-\d+:([\d.]+pt)/).flatten
    available = log.scan(/EXACT-SEVEN-AVAILABLE-WIDTH-\d+:([\d.]+pt)/).flatten
    expect(measured.length).to eq(2)
    expect(available.length).to eq(2)
    measured.zip(available).each do |actual, expected|
      expect(actual.to_f).to be_within(0.1).of(expected.to_f)
    end

    [0, 2].each_with_index do |page_index, index|
      width = index.zero? ? 138.0 : 121.0
      title = PDF_TEXT_LINE_IN_AREA.call(
        generated_pdf.pages[page_index], 'EXACTSEVEN', left_mm: 5.0, right_mm: 5.0 + width,
                                                       top_mm: 5.0, bottom_mm: 21.0
      )
      expect(title).not_to be_nil
      next if title.nil?

      boundary = generated_pdf.pages[page_index].convert_unit(title.boundary, LatexTesting::TargetUnit::MILLIMETERS)
      expected_height = 10.0 * 0.7 * 25.4 / 72.0
      expect(boundary.height).to be_within(0.05).of(expected_height)
      expect(generated_pdf.pages[page_index + 1].text_lines).to be_empty
    end
  end
end
