# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-65

fixture 'A5 Imposed Content Scaling' do
  file '64-a5-imposed-content-scaling.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)
  expected_page_size = boundaries[:page]

  test 'A6 failure retries at A5 with fresh independent front and back scales.' do
    expect(generated_pdf.pages.count).to eq(2)
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end

    front = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[0], 'A5-FALLBACK-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 20, bottom_mm: 210
    )
    back = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[1], 'A5-FALLBACK-SCALE-REFERENCE',
      left_mm: 5, right_mm: 143, top_mm: 0, bottom_mm: 210
    )
    expect(front).not_to be_nil
    expect(back).not_to be_nil
    return if [front, back].any?(&:nil?)

    expect(back.boundary.height).to be < front.boundary.height * 0.99
    expect(back.boundary.height).to be > front.boundary.height * 0.7
  end

  test 'Scaled fallback lines stay within their front and back content areas.' do
    [
      [0, :front_content_with_tolerance],
      [1, :back_content_with_tolerance]
    ].each do |page_index, area_key|
      page = generated_pdf.pages[page_index]
      lines = PDF_BODY_BOUNDARIES.call(page, 'A5-FALLBACK-SCALE-REFERENCE')
      expect(lines).not_to be_empty, "page #{page_index + 1}: scaled body lines are present"
      lines.each do |boundary|
        matcher = be_within(boundaries.fetch(area_key))
        expect(boundary).to matcher, -> { "page #{page_index + 1}: #{matcher.failure_message}" }
      end
    end
  end
end
