# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-03

fixture 'A6 Geometry (Explicit)' do
  file '02-explicit-a6-geometry.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test('The PDF has eight pages.') { expect(generated_pdf.pages.count).to eq(8) }

  test 'All pages are A6 landscape format (148 mm x 105 mm).' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].width)
      expect(page.convert_unit(page.boundary.height,
                               LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].height)
    end
  end

  test 'The page 1 title is within the expected title boundary.' do
    page = generated_pdf.pages[4]
    title_lines = page.text_lines.select { |line| line.text == 'A6 geometry' }
    expect(title_lines.count).to eq(1)

    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 5, forbidden_title_width: 138.0)).to be(false)
  end

  test 'All front content lines are within the page 1 content boundary.' do
    page = generated_pdf.pages[4]
    front_content_lines = page.text_lines.select { |line| line.text.start_with?('FRONT CONTENT LINE') }
    expect(front_content_lines).not_to be_empty

    front_content_lines.each do |line|
      boundary = page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
      matcher = be_within(boundaries[:front_content_with_tolerance])
      expect(boundary).to matcher, -> { "#{line.text}: #{matcher.failure_message}" }
    end
  end

  test 'No continuation line is on page 1' do
    page = generated_pdf.pages[4]
    continuation_lines = page.text_lines.select { |line| line.text.start_with?('CONTINUATION LINE') }
    expect(continuation_lines).to be_empty
  end

  test 'Page 2 has no title frame.' do
    page = generated_pdf.pages[5]
    expect(page.frames.none? { |frame| frame.color == HEADER_COLOR }).to be(true)
  end

  test 'All back content lines are within the page 2 content boundary.' do
    page = generated_pdf.pages[5]
    continuation_lines = page.text_lines.select { |line| line.text.start_with?('CONTINUATION LINE') }
    expect(continuation_lines).not_to be_empty

    continuation_lines.each do |line|
      boundary = page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
      matcher = be_within(boundaries[:back_content_with_tolerance])
      expect(boundary).to matcher, -> { "#{line.text}: #{matcher.failure_message}" }
    end
  end

  test 'The first front content line starts within 1 mm of the content area top.' do
    page = generated_pdf.pages[4]
    first_content_line = page.text_lines.find { |line| line.text.start_with?('FRONT CONTENT LINE') }
    expect(first_content_line).not_to be_nil, 'page 1: first content line is missing'

    line_boundary = page.convert_unit(first_content_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    offset = line_boundary.top - boundaries[:front_content].top
    expect(offset).to be_between(0, 1).inclusive, "page 1: first content line offset is #{offset} mm"
  end

  test 'The first back content line starts within 1 mm of the content area top.' do
    [3, 5].each do |page_index|
      page = generated_pdf.pages[page_index]
      first_content_line = page.text_lines.find { |line| line.text.start_with?('CONTINUATION LINE') }
      expect(first_content_line).not_to be_nil, "page #{page_index + 1}: first content line is missing"
      next unless first_content_line

      line_boundary = page.convert_unit(first_content_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
      offset = line_boundary.top - boundaries[:back_content].top
      expect(offset).to be_between(0, 1).inclusive, "page #{page_index + 1}: first content line offset is #{offset} mm"
    end
  end

  test 'Page 2 only contains continuation lines' do
    page = generated_pdf.pages[5]
    expect(page.text_lines.map(&:text)).to all(start_with('CONTINUATION LINE'))
  end

  test 'Header is 5 mm from the top of page 1.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.boundary.top - page.frames.single { |candidate| candidate.color == HEADER_COLOR }.top,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title].top)
  end

  test 'Header is 5 mm from the left of page 1.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.frames.single { |candidate| candidate.color == HEADER_COLOR }.left - page.boundary.left,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title].left)
  end

  test 'Header is 5 mm from the right of page 1.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.boundary.right - page.frames.single { |candidate| candidate.color == HEADER_COLOR }.right,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Header is 15 mm tall.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.frames.single { |candidate| candidate.color == HEADER_COLOR }.height,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title].height)
  end

  test 'There is a 2 mm gap between the header and front content.' do
    page = generated_pdf.pages[4]
    header = page.frames.single { |candidate| candidate.color == HEADER_COLOR }
    front = page.frames.single { |candidate| candidate.color == CONTENT_COLOR }
    expect(page.convert_unit(header.bottom - front.top,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_AREA_MARGIN)
  end

  test 'Front content is 5 mm from the left of page 1.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.frames.single { |candidate| candidate.color == CONTENT_COLOR }.left - page.boundary.left,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Front content is 5 mm from the right of page 1.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.boundary.right - page.frames.single { |candidate| candidate.color == CONTENT_COLOR }.right,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Front content is 5 mm from the bottom of page 1.' do
    page = generated_pdf.pages[4]
    expect(page.convert_unit(page.frames.single { |candidate| candidate.color == CONTENT_COLOR }.bottom - page.boundary.bottom,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Continuation is 5 mm from the top of page 2.' do
    page = generated_pdf.pages[5]
    expect(page.convert_unit(page.boundary.top - page.frames.single { |candidate| candidate.color == CONTINUATION_COLOR }.top,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Continuation is 5 mm from the left of page 2.' do
    page = generated_pdf.pages[5]
    expect(page.convert_unit(page.frames.single { |candidate| candidate.color == CONTINUATION_COLOR }.left - page.boundary.left,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Continuation is 5 mm from the right of page 2.' do
    page = generated_pdf.pages[5]
    expect(page.convert_unit(page.boundary.right - page.frames.single { |candidate| candidate.color == CONTINUATION_COLOR }.right,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Continuation is 5 mm from the bottom of page 2.' do
    page = generated_pdf.pages[5]
    expect(page.convert_unit(page.frames.single { |candidate| candidate.color == CONTINUATION_COLOR }.bottom - page.boundary.bottom,
                             LatexTesting::TargetUnit::MILLIMETERS)).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
  end

  test 'Layout boundaries allow the tolerance on every edge.' do
    boundary_pairs = [
      [boundaries[:title], boundaries[:title_with_tolerance]],
      [boundaries[:front_content], boundaries[:front_content_with_tolerance]],
      [boundaries[:back_content], boundaries[:back_content_with_tolerance]]
    ]
    edge_directions = { left: -1, top: -1, right: 1, bottom: 1 }

    boundary_pairs.each do |expected, tolerated|
      edge_directions.each do |edge, direction|
        at_tolerance = LatexTesting::Boundary.new(
          **expected.to_h.merge(edge => expected[edge] + direction * LAYOUT_BOUNDARY_TOLERANCE)
        )
        beyond_tolerance = LatexTesting::Boundary.new(
          **expected.to_h.merge(edge => expected[edge] + direction * (LAYOUT_BOUNDARY_TOLERANCE + 0.0001))
        )

        expect(at_tolerance).to be_within(tolerated)
        expect(beyond_tolerance).not_to be_within(tolerated)
      end
    end
  end

  test 'The normal layout title is within the expected boundary with and without debug frames.' do
    aggregate_failures do
      [0, 6].each do |page_index|
        page = generated_pdf.pages[page_index]
        title_lines = page.text_lines.select { |line| line.text == 'Normal layout geometry' }
        expect(title_lines.count).to eq(1), "page #{page_index + 1}: expected one title line"
        next unless title_lines.one?

        boundary = page.convert_unit(title_lines.first.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        expect(boundary).to be_within(boundaries[:title_with_tolerance]), "page #{page_index + 1}"
      end
    end
  end

  test 'The normal front marker is within the expected boundary with and without debug frames.' do
    aggregate_failures do
      [0, 6].each do |page_index|
        page = generated_pdf.pages[page_index]
        marker_lines = page.text_lines.select { |line| line.text == 'NORMALFRONTMARKER' }
        expect(marker_lines.count).to eq(1), "page #{page_index + 1}: expected one front marker"
        next unless marker_lines.one?

        boundary = page.convert_unit(marker_lines.first.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        expect(boundary).to be_within(boundaries[:front_content_with_tolerance]), "page #{page_index + 1}"
      end
    end
  end

  test 'The normal back marker is within the expected boundary with and without debug frames.' do
    aggregate_failures do
      [1, 7].each do |page_index|
        page = generated_pdf.pages[page_index]
        marker_lines = page.text_lines.select { |line| line.text == 'NORMALBACKMARKER' }
        expect(marker_lines.count).to eq(1), "page #{page_index + 1}: expected one back marker"
        next unless marker_lines.one?

        boundary = page.convert_unit(marker_lines.first.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        expect(boundary).to be_within(boundaries[:back_content_with_tolerance]), "page #{page_index + 1}"
      end
    end
  end

  test 'The first normal front content line starts within 1 mm of the area top with and without debug frames.' do
    aggregate_failures do
      [0, 6].each do |page_index|
        page = generated_pdf.pages[page_index]
        first_content_line = page.text_lines.find { |line| line.text == 'NORMALFRONTMARKER' }
        expect(first_content_line).not_to be_nil, "page #{page_index + 1}: first front content line is missing"
        next unless first_content_line

        line_boundary = page.convert_unit(first_content_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        offset = line_boundary.top - boundaries[:front_content].top
        expect(offset).to be_between(0, 1).inclusive, "page #{page_index + 1}: first front line offset is #{offset} mm"
      end
    end
  end

  test 'The first normal back content line starts within 1 mm of the area top with and without debug frames.' do
    aggregate_failures do
      [1, 7].each do |page_index|
        page = generated_pdf.pages[page_index]
        first_content_line = page.text_lines.find { |line| line.text == 'NORMALBACKMARKER' }
        expect(first_content_line).not_to be_nil, "page #{page_index + 1}: first back content line is missing"
        next unless first_content_line

        line_boundary = page.convert_unit(first_content_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        offset = line_boundary.top - boundaries[:back_content].top
        expect(offset).to be_between(0, 1).inclusive, "page #{page_index + 1}: first back line offset is #{offset} mm"
      end
    end
  end

  test 'The normal layout debug variant draws the expected frames.' do
    expect(generated_pdf.pages[6].frames.map(&:color)).to contain_exactly(HEADER_COLOR, CONTENT_COLOR)
    expect(generated_pdf.pages[7].frames.map(&:color)).to contain_exactly(CONTINUATION_COLOR)
  end

  test 'Normal layout text lines and positions are unchanged by debug frames.' do
    [[0, 6], [1, 7]].each do |normal_page_index, debug_page_index|
      normal_page = generated_pdf.pages[normal_page_index]
      debug_page = generated_pdf.pages[debug_page_index]
      normal_lines = normal_page.text_lines
      debug_lines = debug_page.text_lines

      expect(debug_lines.map(&:text)).to eq(normal_lines.map(&:text))

      normal_lines.zip(debug_lines).each do |normal_line, debug_line|
        normal_boundary = normal_page.convert_unit(normal_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        debug_boundary = debug_page.convert_unit(debug_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)

        %i[left top right bottom].each do |edge|
          matcher = be_within(LAYOUT_BOUNDARY_TOLERANCE).of(normal_boundary[edge])
          expect(debug_boundary[edge]).to matcher, "#{normal_line.text} #{edge}"
        end
      end
    end
  end
end
