# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-64

fixture 'Natural Content Scaling' do
  file '63-natural-content-scaling.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'Natural overflow uses one shared scale across both pages.' do
    expect(generated_pdf.pages.count).to eq(4)
    control = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[0], 'NATURAL-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 20, bottom_mm: 105
    )
    front = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[2], 'NATURAL-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 20, bottom_mm: 105
    )
    back = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[3], 'NATURAL-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 0, bottom_mm: 105
    )

    expect(control).not_to be_nil
    expect(front).not_to be_nil
    expect(back).not_to be_nil
    return if [control, front, back].any?(&:nil?)

    expect(front.boundary.height).to be < control.boundary.height * 0.9
    expect(back.boundary.height).to be_within(0.01).of(front.boundary.height)
  end

  test 'Scaled natural-overflow lines stay within their front and back content areas.' do
    [
      [2, :front_content_with_tolerance],
      [3, :back_content_with_tolerance]
    ].each do |page_index, area_key|
      page = generated_pdf.pages[page_index]
      lines = PDF_BODY_BOUNDARIES.call(page, 'NATURAL-SCALE-REFERENCE')
      expect(lines).not_to be_empty, "page #{page_index + 1}: scaled body lines are present"
      lines.each do |boundary|
        matcher = be_within(boundaries.fetch(area_key))
        expect(boundary).to matcher, -> { "page #{page_index + 1}: #{matcher.failure_message}" }
      end
    end
  end
end
