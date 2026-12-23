# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-41

fixture 'Title Scaling' do
  file '41-title-scaling.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'Short titles grow beyond 10 pt and remain height-limited with or without a reference.' do
    expect(generated_pdf.pages.count).to eq(8)
    short_pages = [generated_pdf.pages[0], generated_pdf.pages[2]]
    short_lines = short_pages.each_with_index.map do |page, index|
      width = index.zero? ? 138.0 : 121.0
      PDF_TEXT_LINE_IN_AREA.call(page, 'M', left_mm: 5.0, right_mm: 5.0 + width, top_mm: 5.0, bottom_mm: 30.0)
    end
    controls = short_pages.map do |page|
      PDF_TEXT_LINE_IN_AREA.call(page, 'CONTROLM', left_mm: 5.0, right_mm: 143.0, top_mm: 21.5, bottom_mm: 35.0)
    end
    expect(short_lines).not_to include(nil)
    expect(controls).not_to include(nil)
    return if short_lines.include?(nil) || controls.include?(nil)

    short_boundaries = short_pages.zip(short_lines).map do |page, line|
      page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    end
    control_boundaries = short_pages.zip(controls).map do |page, line|
      page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    end
    short_boundaries.each_with_index do |boundary, index|
      expect(boundary.height).to be > control_boundaries[index].height + 0.05
    end
    expect(short_boundaries[0].height).to be_within(0.05).of(short_boundaries[1].height)
  end

  test 'Long titles scale down uniformly to their available widths and stay clear of references.' do
    no_reference_page = generated_pdf.pages[4]
    reference_page = generated_pdf.pages[6]
    long_text = 'M' * 28
    title_lines = [no_reference_page, reference_page].each_with_index.map do |page, index|
      width = index.zero? ? 138.0 : 121.0
      PDF_TEXT_LINE_IN_AREA.call(page, long_text, left_mm: 5.0, right_mm: 5.0 + width, top_mm: 5.0, bottom_mm: 21.0)
    end
    expect(title_lines).not_to include(nil)
    return if title_lines.include?(nil)

    title_boundaries = [no_reference_page, reference_page].zip(title_lines).map do |page, line|
      page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    end
    expect(title_boundaries[1].width).to be < title_boundaries[0].width
    expect(title_boundaries[1].height).to be < title_boundaries[0].height
    expect(title_boundaries[0].width / title_boundaries[1].width)
      .to be_within(0.03).of(title_boundaries[0].height / title_boundaries[1].height)

    reference_line = PDF_TEXT_LINE_IN_AREA.call(
      reference_page, 'Ref', left_mm: 128.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 21.0
    )
    expect(reference_line).not_to be_nil
    return if reference_line.nil?

    reference_boundary = reference_page.convert_unit(reference_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(title_boundaries[1].right).to be < reference_boundary.left
  end

  test 'Scaled title text remains inside its fixed header area in normal and debug mode.' do
    [0, 2, 4, 6].each do |page_index|
      page = generated_pdf.pages[page_index]
      title_text = page_index < 4 ? 'M' : 'M' * 28
      width = [0, 4].include?(page_index) ? 138.0 : 121.0
      title = PDF_TEXT_LINE_IN_AREA.call(
        page, title_text, left_mm: 5.0, right_mm: 5.0 + width, top_mm: 5.0, bottom_mm: 30.0
      )
      expect(title).not_to be_nil
      next if title.nil?

      boundary = page.convert_unit(title.boundary, LatexTesting::TargetUnit::MILLIMETERS)
      area = [0, 4].include?(page_index) ? boundaries[:title] : boundaries[:title_with_reference]
      expect(boundary.left).to be >= area.left - LAYOUT_BOUNDARY_TOLERANCE
      expect(boundary.right).to be <= area.right + LAYOUT_BOUNDARY_TOLERANCE
      expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, page_index + 1, forbidden_title_width: width)).to be(false)
      expect(page.text_lines.select { |line| line.text.gsub(/\s+/, '') == 'LONGBODY' }.length).to eq(page_index >= 4 ? 1 : 0)
    end
    expect(generated_pdf.pages[1].text_lines).to be_empty
    expect(generated_pdf.pages[3].text_lines).to be_empty
    expect(generated_pdf.pages[4].frames.map(&:color)).to contain_exactly(HEADER_COLOR, CONTENT_COLOR)
    expect(generated_pdf.pages[6].frames.map(&:color)).to contain_exactly(HEADER_COLOR, REFERENCE_COLOR, CONTENT_COLOR)
    [5, 7].each do |page_index|
      expect(generated_pdf.pages[page_index].text_lines).to be_empty
      expect(generated_pdf.pages[page_index].frames.to_a).to be_empty
    end
  end
end
