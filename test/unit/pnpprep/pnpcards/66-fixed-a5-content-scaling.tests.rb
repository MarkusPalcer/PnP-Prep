# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-67

fixture 'Fixed A5 Content Scaling' do
  file '66-fixed-a5-content-scaling.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)

  test 'A fixed A5 card scales its explicit back side independently.' do
    expect(generated_pdf.pages.count).to eq(2)
    front = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[0], 'FIXED-A5-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 20, bottom_mm: 210
    )
    back = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[1], 'FIXED-A5-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 0, bottom_mm: 210
    )
    expect(front).not_to be_nil
    expect(back).not_to be_nil
    return if [front, back].any?(&:nil?)

    expect(back.boundary.height).to be < front.boundary.height * 0.99
    expect(back.boundary.height).to be > front.boundary.height * 0.7
  end

  test 'Scaled fixed-size lines stay within their front and back content areas.' do
    [
      [0, :front_content_with_tolerance],
      [1, :back_content_with_tolerance]
    ].each do |page_index, area_key|
      page = generated_pdf.pages[page_index]
      lines = PDF_BODY_BOUNDARIES.call(page, 'FIXED-A5-SCALE-REFERENCE')
      expect(lines).not_to be_empty, "page #{page_index + 1}: scaled body lines are present"
      lines.each do |boundary|
        matcher = be_within(boundaries.fetch(area_key))
        expect(boundary).to matcher, -> { "page #{page_index + 1}: #{matcher.failure_message}" }
      end
    end
  end
end
