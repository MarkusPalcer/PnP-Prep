# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-19

fixture 'Title Width Fitting' do
  file '19-title-too-wide.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'A title 0.1 mm wider than its area is scaled to fit.' do
    expect(generated_pdf.pages.count).to eq(2)
    title = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[0], 'Toowide', left_mm: 5.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 21.0
    )
    expect(title).not_to be_nil
    return if title.nil?

    boundary = generated_pdf.pages[0].convert_unit(title.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(boundary).to be_within(TITLE_TEXT_BOUNDARY_WITH_TOLERANCE.call(boundaries[:title]))
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end
end
