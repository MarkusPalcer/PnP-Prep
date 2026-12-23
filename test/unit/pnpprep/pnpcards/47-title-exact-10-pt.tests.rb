# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-47

fixture 'Title Exact 10 pt' do
  file '47-title-exact-10-pt.tex'
  build_timeout "1m"

  test 'A title exactly at the 10 pt horizontal boundary keeps its base size.' do
    expect(generated_pdf.pages.count).to eq(2)
    page = generated_pdf.pages[0]
    title = PDF_TEXT_LINE_IN_AREA.call(page, 'EXACTTEN', left_mm: 5.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 21.0)
    body = page.text_lines.find { |line| line.text.gsub(/\s+/, '') == 'BODY' }
    expect(title).not_to be_nil
    expect(body).not_to be_nil
    return if title.nil? || body.nil?

    title_boundary = page.convert_unit(title.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    body_boundary = page.convert_unit(body.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(title_boundary.height).to be_within(0.1).of(body_boundary.height)
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end
end
