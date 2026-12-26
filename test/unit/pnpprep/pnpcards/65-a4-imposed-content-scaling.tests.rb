# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-66

fixture 'A4 Imposed Content Scaling' do
  file '65-a4-imposed-content-scaling.tex'
  build_timeout "1m"
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(width: 297, height: 210)[:page]
  card_boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)

  test 'A6 failure retries at A5 and imposes the scaled pair on A4.' do
    expect(generated_pdf.pages.count).to eq(2)
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end

    front = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[0], 'A4-FALLBACK-SCALE-REFERENCE',
      left_mm: 0, right_mm: 148.5, top_mm: 20, bottom_mm: 210
    )
    back = PDF_TEXT_LINE_IN_AREA.call(
      generated_pdf.pages[1], 'A4-FALLBACK-SCALE-REFERENCE',
      left_mm: 148.5, right_mm: 297, top_mm: 0, bottom_mm: 210
    )
    expect(front).not_to be_nil
    expect(back).not_to be_nil
    return if [front, back].any?(&:nil?)

    expect(back.boundary.height).to be < front.boundary.height * 0.99
    expect(back.boundary.height).to be > front.boundary.height * 0.7
  end

  test 'The fallback title text stays completely inside the left A5 title area.' do
    page = generated_pdf.pages[0]
    title = page.text_lines.find { |line| line.text.include?('A4 fallback scaling') }
    expect(title).not_to be_nil
    return if title.nil?

    title_area = BOUNDARIES_FOR_PAGE_SIZE.call(width: 148.0, height: 210.0)[:title]
    boundary = page.convert_unit(title.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(boundary).to be_within(TITLE_TEXT_BOUNDARY_WITH_TOLERANCE.call(title_area))
  end

  test 'Scaled fallback body lines stay within the left A5 front and back content areas.' do
    [
      [0, :front_content_with_tolerance],
      [1, :back_content_with_tolerance]
    ].each do |page_index, area_key|
      page = generated_pdf.pages[page_index]
      lines = PDF_BODY_BOUNDARIES.call(page, 'A4-FALLBACK-SCALE-REFERENCE')
      expect(lines).not_to be_empty, "page #{page_index + 1}: scaled body lines are present"
      lines.each do |boundary|
        matcher = be_within(card_boundaries.fetch(area_key))
        expect(boundary).to matcher, -> { "page #{page_index + 1}: #{matcher.failure_message}" }
      end
    end
  end
end
