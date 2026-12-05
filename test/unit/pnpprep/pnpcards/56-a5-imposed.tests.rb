# frozen_string_literal: true

require_relative 'helpers'

fixture 'A5 Imposed Layout' do
  file '56-a5-imposed.tex'
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)[:page]
  top_slot = { left_mm: 0, right_mm: 148, top_mm: 0, bottom_mm: 105 }
  bottom_slot = { left_mm: 0, right_mm: 148, top_mm: 105, bottom_mm: 210 }
  rasterized_page_has_gray_line = lambda do |path, page_number|
    Dir.mktmpdir('pnpcards-cutline-') do |directory|
      image_path = File.join(directory, 'page.pgm')
      _stdout, stderr, status = Open3.capture3(
        'gs', '-q', '-dSAFER', '-dBATCH', '-dNOPAUSE', '-sDEVICE=pgmraw', '-r300',
        "-dFirstPage=#{page_number}", "-dLastPage=#{page_number}",
        "-sOutputFile=#{image_path}", path
      )
      raise "Ghostscript failed to rasterize page #{page_number}: #{stderr}" unless status.success?

      image = File.binread(image_path)
      header, pixels = image.split("\n255\n", 2)
      header_lines = header.lines.reject { |line| line.start_with?('#') }
      width, height = header_lines.last.split.map(&:to_i)
      raise "Ghostscript produced an incomplete raster for page #{page_number}" unless pixels&.bytesize == width * height

      center_row = (height / 2.0).round
      [width / 4, width / 2, 3 * width / 4].all? do |x|
        gray_rows = (-8..8).filter_map do |offset|
          y = center_row + offset
          intensity = pixels.getbyte(y * width + x)
          intensity if intensity.between?(110, 145)
        end
        gray_rows.length.between?(2, 5)
      end
    end
  end

  test 'Three cards are imposed as two front/back page pairs.' do
    expect(generated_pdf.pages.count).to eq(4)
  end

  test 'The first page pair is emitted as soon as the second card is complete.' do
    expect(log).to include('A5-IMPOSED-PAGES-AFTER-TWO:3')
  end

  test 'All imposed pages are A5 portrait.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end
  end

  test 'The first page groups the first two fronts top then bottom.' do
    page = generated_pdf.pages[0]
    top_front = PDF_TEXT_LINE_IN_AREA.call(page, 'FRONT-A', **top_slot)
    bottom_front = PDF_TEXT_LINE_IN_AREA.call(page, 'FRONT-B', **bottom_slot)

    expect(top_front).not_to be_nil
    expect(bottom_front).not_to be_nil
    expect(PDF_TEXT_IN_DRAW_ORDER.call(page)).not_to include('BACKA', 'BACKB')
  end

  test 'The second page groups the first two backs in the same positions.' do
    page = generated_pdf.pages[1]
    top_back = PDF_TEXT_LINE_IN_AREA.call(page, 'BACK-A', **top_slot)
    bottom_back = PDF_TEXT_LINE_IN_AREA.call(page, 'BACK-B', **bottom_slot)

    expect(top_back).not_to be_nil
    expect(bottom_back).not_to be_nil
    expect(PDF_TEXT_IN_DRAW_ORDER.call(page)).not_to include('FRONTA', 'FRONTB')
  end

  test 'Each imposed slot preserves the A6 content margins and vertical layout.' do
    front = generated_pdf.pages[0]
    back = generated_pdf.pages[1]
    a6_boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)
    top_front = PDF_TEXT_LINE_IN_AREA.call(front, 'FRONT-A', **top_slot)
    bottom_front = PDF_TEXT_LINE_IN_AREA.call(front, 'FRONT-B', **bottom_slot)
    top_back = PDF_TEXT_LINE_IN_AREA.call(back, 'BACK-A', **top_slot)
    bottom_back = PDF_TEXT_LINE_IN_AREA.call(back, 'BACK-B', **bottom_slot)

    expect(front.convert_unit(top_front.boundary, LatexTesting::TargetUnit::MILLIMETERS).top)
      .to be_within(1).of(a6_boundaries[:front_content].top)
    expect(front.convert_unit(bottom_front.boundary, LatexTesting::TargetUnit::MILLIMETERS).top)
      .to be_within(1).of(a6_boundaries[:front_content].top + 105)
    expect(back.convert_unit(top_back.boundary, LatexTesting::TargetUnit::MILLIMETERS).top)
      .to be_within(1).of(a6_boundaries[:back_content].top)
    expect(back.convert_unit(bottom_back.boundary, LatexTesting::TargetUnit::MILLIMETERS).top)
      .to be_within(1).of(a6_boundaries[:back_content].top + 105)
    [top_front, bottom_front].each do |line|
      expect(front.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS).left)
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
    end
    [top_back, bottom_back].each do |line|
      expect(back.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS).left)
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(EXPECTED_PAGE_BORDER)
    end
  end

  test 'The final odd card occupies the top slot and leaves the bottom blank.' do
    front = generated_pdf.pages[2]
    back = generated_pdf.pages[3]

    expect(PDF_TEXT_LINE_IN_AREA.call(front, 'FRONT-C', **top_slot)).not_to be_nil
    expect(PDF_TEXT_LINE_IN_AREA.call(back, 'BACK-C', **top_slot)).not_to be_nil
    expect(front.text_lines.none? do |line|
      line.text.include?('FRONT-') &&
        front.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS).top > 105
    end).to be(true)
    expect(back.text_lines.none? do |line|
      line.text.include?('BACK-') &&
        back.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS).top > 105
    end).to be(true)
  end

  test 'Every imposed page has a gray 1px-high cutting line at the slot boundary.' do
    generated_pdf.pages.each_with_index do |_page, index|
      expect(rasterized_page_has_gray_line.call(pdf_path, index + 1)).to be(true)
    end
  end
end
