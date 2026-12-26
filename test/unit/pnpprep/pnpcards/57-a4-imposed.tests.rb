# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-57

fixture 'A4 Imposed Layout' do
  file '57-a4-imposed.tex'
  build_timeout '1m'
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(width: 297, height: 210)[:page]
  left_a5_slot = { left_mm: 0, right_mm: 148.5, top_mm: 0, bottom_mm: 210 }
  right_a5_slot = { left_mm: 148.5, right_mm: 297, top_mm: 0, bottom_mm: 210 }
  rasterized_page_gray_pixels = lambda do |path, page_number, x_mm:, y_mm:, axis:|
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

      if axis == :vertical
        coordinate = (x_mm * width / 297.0).round
        (-3..3).map do |offset|
          x = coordinate + offset
          (0...height).count do |y|
            pixels.getbyte(y * width + x).between?(110, 145)
          end
        end.max
      else
        coordinate = (y_mm * height / 210.0).round
        (0...width).count do |x|
          pixels.getbyte(coordinate * width + x).between?(110, 145)
        end
      end
    end
  end

  test 'Three A5 page pairs become two A4 front/back pairs.' do
    expect(generated_pdf.pages.count).to eq(4)
  end

  test 'A5 page pairs are held until two complete pairs are ready.' do
    expect(log).to include('A4-IMPOSED-PAGES-AFTER-FIRST-PAIR:1')
    expect(log).to include('A4-IMPOSED-PAGES-AFTER-SECOND-PAIR:3')
  end

  test 'All imposed pages are A4 landscape.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end
  end

  test 'The first A4 front places the first A5 pair left and the second right.' do
    page = generated_pdf.pages[0]

    expect(PDF_TEXT_LINE_IN_AREA.call(page, 'FRONT-A', **left_a5_slot)).not_to be_nil
    expect(PDF_TEXT_LINE_IN_AREA.call(page, 'FRONT-C', **right_a5_slot)).not_to be_nil
    expect(PDF_TEXT_IN_DRAW_ORDER.call(page)).not_to include('BACK-A', 'BACK-B', 'BACK-C', 'BACK-D')
  end

  test 'The first A4 back reverses the A5-pair order for short-edge duplex.' do
    page = generated_pdf.pages[1]

    expect(PDF_TEXT_LINE_IN_AREA.call(page, 'BACK-C', **left_a5_slot)).not_to be_nil
    expect(PDF_TEXT_LINE_IN_AREA.call(page, 'BACK-A', **right_a5_slot)).not_to be_nil
    expect(PDF_TEXT_IN_DRAW_ORDER.call(page)).not_to include('FRONT-A', 'FRONT-B', 'FRONT-C', 'FRONT-D')
  end

  test 'A final unmatched A5 pair is emitted on the left with the right half blank.' do
    front = generated_pdf.pages[2]

    expect(PDF_TEXT_LINE_IN_AREA.call(front, 'FRONT-E', **left_a5_slot)).not_to be_nil
    expect(PDF_TEXT_LINE_IN_AREA.call(front, 'FRONT-E', **right_a5_slot)).to be_nil
  end

  test 'A final unmatched A5 pair is still reversed in A5-pair order for short-edge duplex.' do
    back = generated_pdf.pages[3]

    expect(PDF_TEXT_LINE_IN_AREA.call(back, 'BACK-E', **left_a5_slot)).to be_nil
    expect(PDF_TEXT_LINE_IN_AREA.call(back, 'BACK-E', **right_a5_slot)).not_to be_nil
  end

  test 'The vertical A5 cutting guide is gray and dashed on fronts only.' do
    front_guide_pixels = [1, 3].sum do |page_number|
      rasterized_page_gray_pixels.call(pdf_path, page_number, x_mm: 148.5, y_mm: 105, axis: :vertical)
    end
    back_guide_pixels = [2, 4].sum do |page_number|
      rasterized_page_gray_pixels.call(pdf_path, page_number, x_mm: 148.5, y_mm: 105, axis: :vertical)
    end

    expect(front_guide_pixels).to be > 10
    expect(front_guide_pixels).to be < 4000
    expect(back_guide_pixels).to eq(0)
  end

  test 'The A6 cutting guides are dashed on A5 fronts and absent from backs.' do
    front_guide_pixels = rasterized_page_gray_pixels.call(
      pdf_path, 1, x_mm: 0, y_mm: 105, axis: :horizontal
    )
    back_guide_pixels = rasterized_page_gray_pixels.call(
      pdf_path, 2, x_mm: 0, y_mm: 105, axis: :horizontal
    )

    expect(front_guide_pixels).to be > 10
    expect(front_guide_pixels).to be < 3000
    expect(back_guide_pixels).to eq(0)
  end
end
