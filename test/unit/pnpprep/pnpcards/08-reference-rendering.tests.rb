# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-08

fixture 'Reference Rendering' do
  file '08-reference-rendering.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'Normal and debug reference cards keep their page count and front/back order.' do
    expect(generated_pdf.pages.count).to eq(24)
    [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23].each do |back_page_index|
      expect(generated_pdf.pages[back_page_index].text_lines).to be_empty
    end
  end

  test 'A single-line reference prints completely within its own area.' do
    page = generated_pdf.pages[2]
    reference_line = page.text_lines.find { |line| line.text.gsub(/\s+/, '') == 'WdZ.567' }
    expect(reference_line).not_to be_nil
    return if reference_line.nil?

    reference_boundary = page.convert_unit(reference_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(reference_boundary).to be_within(LAYOUT_BOUNDARY_WITH_TOLERANCE.call(boundaries[:reference]))
  end

  test 'An explicit two-line reference keeps both lines in order and within the reference area.' do
    page = generated_pdf.pages[4]
    reference_lines = page.text_lines.select do |line|
      %w[WdZ.567 Wdz.567].include?(line.text.gsub(/\s+/, ''))
    end
    expect(reference_lines.map { |line| line.text.gsub(/\s+/, '') }).to eq(%w[WdZ.567 Wdz.567])
    return unless reference_lines.length == 2

    reference_boundaries = reference_lines.map do |line|
      page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    end
    reference_boundaries.each do |boundary|
      expect(boundary).to be_within(LAYOUT_BOUNDARY_WITH_TOLERANCE.call(boundaries[:reference]))
    end
    expect(reference_boundaries[1].top).to be > reference_boundaries[0].top
  end

  test 'A naturally wrapped reference remains complete on two lines.' do
    lines = generated_pdf.pages[6].text_lines.map(&:text)
    expect(lines).to include('WdZ. 567', 'Wdz. 567')
  end

  test 'Formatted and macro-generated references are rendered, and their active size is 9 pt with 11 pt leading.' do
    formatted_lines = generated_pdf.pages[8].text_lines.map(&:text)
    expect(formatted_lines.join(' ')).to include('Bold ref')
    expect(generated_pdf.pages[10].text_lines.map(&:text)).to include('MacroRef')
    expect(log).to include('REFERENCE-FONT:9pt:11.0pt')
  end

  test 'A rendered reference has the same width as the same text set directly at 9 pt.' do
    reference_line = generated_pdf.pages[2].text_lines.find { |line| line.text.gsub(/\s+/, '') == 'WdZ.567' }
    control_line = generated_pdf.pages[22].text_lines.find { |line| line.text.gsub(/\s+/, '') == 'WdZ.567' }
    expect(reference_line).not_to be_nil
    expect(control_line).not_to be_nil
    return if reference_line.nil? || control_line.nil?

    reference_boundary = generated_pdf.pages[2].convert_unit(reference_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    control_boundary = generated_pdf.pages[22].convert_unit(control_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(reference_boundary.width).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(control_boundary.width)
  end

  test 'A nonempty title and its reference both appear on the same front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[12])
    expect(text).to include('Titlebesidereference', 'Command', 'reference')
    expect(generated_pdf.pages[13].text_lines).to be_empty
  end

  test 'References only appear on their own fronts, and normal mode has no frames.' do
    expect(generated_pdf.pages[0].text_lines.map { |line| line.text.gsub(/\s+/, '') }).not_to include('WdZ.567', 'Wdz.567')
    expect(generated_pdf.pages[2].text_lines.map { |line| line.text.gsub(/\s+/, '') }).to include('WdZ.567')
    expect(generated_pdf.pages[4].text_lines.map { |line| line.text.gsub(/\s+/, '') }).to include('WdZ.567', 'Wdz.567')
    14.times do |page_index|
      expect(generated_pdf.pages[page_index].frames.to_a).to be_empty
    end
  end

  test 'The front content position is unchanged by a reference.' do
    no_reference_page = generated_pdf.pages[0]
    reference_page = generated_pdf.pages[2]
    no_reference_line = no_reference_page.text_lines.find { |line| line.text.gsub(/\s+/, '') == 'REFERENCECONTENTPOSITIONMARKER' }
    reference_line = reference_page.text_lines.find { |line| line.text.gsub(/\s+/, '') == 'REFERENCECONTENTPOSITIONMARKER' }
    expect(no_reference_line).not_to be_nil
    expect(reference_line).not_to be_nil
    return if no_reference_line.nil? || reference_line.nil?

    no_reference_boundary = no_reference_page.convert_unit(no_reference_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    reference_boundary = reference_page.convert_unit(reference_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    %i[left top right bottom].each do |edge|
      expect(reference_boundary[edge]).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(no_reference_boundary[edge])
    end
    expect(reference_boundary).to be_within(boundaries[:front_content_with_tolerance])
  end

  test 'Debug frames identify the reference area only when a reference exists.' do
    no_reference_frames = generated_pdf.pages[14].frames.map(&:color)
    expect(no_reference_frames).to contain_exactly(HEADER_COLOR, CONTENT_COLOR)

    [16, 18].each do |page_index|
      frames = generated_pdf.pages[page_index].frames
      expect(frames.map(&:color)).to contain_exactly(HEADER_COLOR, REFERENCE_COLOR, CONTENT_COLOR)
      expect(frames.count { |frame| frame.color == REFERENCE_COLOR }).to eq(1)
    end
  end

  test 'Debug frames have the required header widths, reference size, gap, and page inset.' do
    page = generated_pdf.pages[18]
    title_frame = page.frames.single { |frame| frame.color == HEADER_COLOR }
    reference_frame = page.frames.single { |frame| frame.color == REFERENCE_COLOR }
    frame_boundary = lambda do |frame|
      LatexTesting::Boundary.new(
        left: page.convert_unit(frame.left, LatexTesting::TargetUnit::MILLIMETERS),
        top: page.convert_unit(page.boundary.top - frame.top, LatexTesting::TargetUnit::MILLIMETERS),
        right: page.convert_unit(frame.right, LatexTesting::TargetUnit::MILLIMETERS),
        bottom: page.convert_unit(page.boundary.top - frame.bottom, LatexTesting::TargetUnit::MILLIMETERS)
      )
    end
    title_boundary = frame_boundary.call(title_frame)
    reference_boundary = frame_boundary.call(reference_frame)

    expect(title_boundary).to be_within(LAYOUT_BOUNDARY_WITH_TOLERANCE.call(boundaries[:title_with_reference]))
    expect(reference_boundary).to be_within(LAYOUT_BOUNDARY_WITH_TOLERANCE.call(boundaries[:reference]))
    expect(reference_boundary.left - title_boundary.right).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_AREA_MARGIN)

    full_page = generated_pdf.pages[14]
    full_frame = full_page.frames.single { |frame| frame.color == HEADER_COLOR }
    expect(full_page.convert_unit(full_frame.right - full_frame.left, LatexTesting::TargetUnit::MILLIMETERS))
      .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(138.0)
  end

  test 'Debug and normal reference cards have identical text and positions.' do
    [[2, 16], [4, 18], [4, 20]].each do |normal_page_index, debug_page_index|
      normal_page = generated_pdf.pages[normal_page_index]
      debug_page = generated_pdf.pages[debug_page_index]
      expect(debug_page.text_lines.map(&:text)).to eq(normal_page.text_lines.map(&:text))

      normal_page.text_lines.zip(debug_page.text_lines).each do |normal_line, debug_line|
        normal_boundary = normal_page.convert_unit(normal_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        debug_boundary = debug_page.convert_unit(debug_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        %i[left top right bottom].each do |edge|
          expect(debug_boundary[edge]).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(normal_boundary[edge])
        end
      end
    end
  end
end
