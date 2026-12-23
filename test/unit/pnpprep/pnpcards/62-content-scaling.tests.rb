# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-63

fixture 'Explicit Content Scaling' do
  file '62-explicit-content-scaling.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'An explicit back side that fits at the minimum font size is rendered.' do
    expect(generated_pdf.pages.count).to eq(4)
    expect(PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1]))
      .to include('BACK-CONTENT-LINE')
    expect(PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[3]))
      .to include('FLOOR-SCALE-REFERENCE')
  end

  test 'The front and back are scaled independently and local font sizes keep their ratio.' do
    front = generated_pdf.pages[0]
    back = generated_pdf.pages[1]
    front_marker = PDF_TEXT_LINE_IN_AREA.call(
      front, 'FONT-SCALE-REFERENCE', left_mm: 5, right_mm: 143, top_mm: 20, bottom_mm: 105
    )
    back_marker = PDF_TEXT_LINE_IN_AREA.call(
      back, 'FONT-SCALE-REFERENCE', left_mm: 5, right_mm: 143, top_mm: 0, bottom_mm: 105
    )
    local_marker = PDF_TEXT_LINE_IN_AREA.call(
      back, 'LOCAL-SCALE-REFERENCE', left_mm: 5, right_mm: 143, top_mm: 0, bottom_mm: 105
    )

    expect(front_marker).not_to be_nil, 'front reference marker'
    expect(back_marker).not_to be_nil, 'back reference marker'
    expect(local_marker).not_to be_nil, 'locally sized marker'
    return if [front_marker, back_marker, local_marker].any?(&:nil?)

    expect(back_marker.boundary.height).to be < front_marker.boundary.height * 0.9
    expect(back_marker.boundary.height).to be > front_marker.boundary.height * 0.6
    expect(local_marker.boundary.height / back_marker.boundary.height)
      .to be_within(0.1).of(2)
  end

  test 'The default 7 pt minimum is the lowest regular text size used.' do
    front_marker = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[2], 'FLOOR-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 20, bottom_mm: 105
    )
    back_marker = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[3], 'FLOOR-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 0, bottom_mm: 105
    )

    expect(front_marker).not_to be_nil
    expect(back_marker).not_to be_nil
    return if [front_marker, back_marker].any?(&:nil?)

    expect(back_marker.boundary.height / front_marker.boundary.height)
      .to be_within(0.05).of(0.7)
  end

  test 'All scaled body lines stay within their front and back content areas.' do
    [
      [0, 'FONT-SCALE-REFERENCE', :front_content_with_tolerance],
      [1, 'BACK-CONTENT-LINE', :back_content_with_tolerance],
      [2, 'FLOOR-SCALE-REFERENCE', :front_content_with_tolerance],
      [3, 'FLOOR-SCALE-REFERENCE', :back_content_with_tolerance]
    ].each do |page_index, marker, area_key|
      page = generated_pdf.pages[page_index]
      lines = PDF_BODY_BOUNDARIES.call(page, marker)
      expect(lines).not_to be_empty, "page #{page_index + 1}: scaled body lines are present"
      lines.each do |boundary|
        matcher = be_within(boundaries.fetch(area_key))
        expect(boundary).to matcher, -> { "page #{page_index + 1}: #{matcher.failure_message}" }
      end
    end
  end
end
