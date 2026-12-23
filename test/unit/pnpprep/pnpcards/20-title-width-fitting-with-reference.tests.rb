# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-20

fixture 'Title Width Fitting With Reference' do
  file '20-title-too-wide-with-reference.tex'
  build_timeout "1m"

  test 'A referenced title 0.1 mm wider than its area stays separate from the reference.' do
    expect(generated_pdf.pages.count).to eq(2)
    page = generated_pdf.pages[0]
    title = PDF_TEXT_LINE_IN_AREA.call(
      page, 'Onlywithoutreference', left_mm: 5.0, right_mm: 126.0, top_mm: 5.0, bottom_mm: 21.0
    )
    reference = PDF_TEXT_LINE_IN_AREA.call(page, 'Ref', left_mm: 128.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 21.0)
    expect(title).not_to be_nil
    expect(reference).not_to be_nil
    return if title.nil? || reference.nil?

    title_boundary = page.convert_unit(title.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    reference_boundary = page.convert_unit(reference.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(title_boundary.right).to be < reference_boundary.left
    expect(page.text_lines.map(&:text).join.gsub(/\s+/, '')).to include('Onlywithoutreference', 'Ref')
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end
end
