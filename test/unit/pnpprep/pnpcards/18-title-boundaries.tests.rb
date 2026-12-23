# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-18

fixture 'Title Boundaries' do
  file '18-title-boundaries.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'Normal titles scale from one 10 pt bold line and are height-limited with or without a reference.' do
    expect(generated_pdf.pages.count).to eq(10)
    expect(log.scan('TITLE-FONT:10pt').size).to eq(2)
    control = log[/TITLE-CONTROL:([\d.]+pt)/, 1]
    measured = log.scan(/TITLE-MEASURED:([\d.]+pt)/).flatten
    measured_heights = log.scan(/TITLE-HEIGHT-MEASURED:([\d.]+pt)/).flatten
    available_widths = log.scan(/TITLE-AVAILABLE-WIDTH:([\d.]+pt)/).flatten
    available_heights = log.scan(/TITLE-AVAILABLE-HEIGHT:([\d.]+pt)/).flatten
    expect(control).not_to be_nil
    expect(measured.length).to eq(5)
    expect(measured_heights.length).to eq(5)
    expect(available_widths.length).to eq(5)
    expect(available_heights.length).to eq(5)
    expect(measured.first(2).map(&:to_f).first).to be > control.to_f
    expect(measured.first(2).map(&:to_f).first).to be_within(0.01).of(measured[1].to_f)
    measured_heights.first(2).each do |height|
      expect(height.to_f).to be_within(0.05).of(available_heights.first.to_f)
    end
    [2, 3, 4].each do |index|
      expect(measured[index].to_f).to be_within(0.05).of(available_widths[index].to_f)
    end
    [0, 2].each do |index|
      width = index.zero? ? 138.0 : 121.0
      title = PDF_TEXT_LINE_IN_AREA.call(
        generated_pdf.pages[index], 'Title', left_mm: 5.0, right_mm: 5.0 + width,
                                             top_mm: 5.0, bottom_mm: 30.0
      )
      expect(title).not_to be_nil
      expect(generated_pdf.pages[index + 1].text_lines).to be_empty
    end
  end

  test 'Titles just inside each width and the shared intermediate title are accepted.' do
    [[4, 'Full width title'], [6, 'Narrow title'], [8, 'Only without reference']].each do |index, title|
      page = generated_pdf.pages[index]
      title_line = page.text_lines.find { |line| line.text.include?(title) }
      expect(title_line).not_to be_nil
      next if title_line.nil?

      boundary = page.convert_unit(title_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
      if index == 6
        title_frame = page.frames.single { |frame| frame.color == HEADER_COLOR }
        expect(boundary.left).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title_with_reference].left)
        expect(page.convert_unit(title_frame.left - page.boundary.left, LatexTesting::TargetUnit::MILLIMETERS))
          .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title_with_reference].left)
        expect(page.convert_unit(title_frame.width, LatexTesting::TargetUnit::MILLIMETERS))
          .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title_with_reference].width)
        expect(page.convert_unit(page.boundary.top - title_frame.top, LatexTesting::TargetUnit::MILLIMETERS))
          .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title_with_reference].top)
        expect(page.convert_unit(title_frame.height, LatexTesting::TargetUnit::MILLIMETERS))
          .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:title_with_reference].height)
        expect(page.convert_unit(page.boundary.right - title_frame.right, LatexTesting::TargetUnit::MILLIMETERS))
          .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].right - boundaries[:title_with_reference].right)
      else
        expect(boundary).to be_within(boundaries[:title_with_tolerance])
      end
    end
  end
end
