# frozen_string_literal: true

require 'open3'
require 'tmpdir'

LAYOUT_BOUNDARY_TOLERANCE = 0.01 # Millimeters
LAYOUT_BOUNDARY_WITH_TOLERANCE = lambda do |boundary|
  LatexTesting::Boundary.new(
    left: boundary.left - LAYOUT_BOUNDARY_TOLERANCE,
    top: boundary.top - LAYOUT_BOUNDARY_TOLERANCE,
    right: boundary.right + LAYOUT_BOUNDARY_TOLERANCE,
    bottom: boundary.bottom + LAYOUT_BOUNDARY_TOLERANCE
  ).freeze
end

A6_PAGE_SIZE = { width: 148.0, height: 105.0 }.freeze
A5_PAGE_SIZE = { width: A6_PAGE_SIZE[:width], height: A6_PAGE_SIZE[:height] * 2 }.freeze

EXPECTED_PAGE_BORDER = 5.0 # Millimeters
EXPECTED_AREA_MARGIN = 2.0 # Millimeters
BOUNDARIES_FOR_PAGE_SIZE = lambda do |page_size|
  page = LatexTesting::Boundary.new(
    left: 0.0, top: 0.0, bottom: page_size.fetch(:height), right: page_size.fetch(:width)
  ).freeze
  title = LatexTesting::Boundary.new(
    left: EXPECTED_PAGE_BORDER,
    top: EXPECTED_PAGE_BORDER,
    height: 15.0,
    right: page.right - EXPECTED_PAGE_BORDER
  ).freeze
  front_content = LatexTesting::Boundary.new(
    left: EXPECTED_PAGE_BORDER,
    top: title.bottom + EXPECTED_AREA_MARGIN,
    right: page.right - EXPECTED_PAGE_BORDER,
    bottom: page.bottom - EXPECTED_PAGE_BORDER
  ).freeze
  back_content = LatexTesting::Boundary.new(
    left: EXPECTED_PAGE_BORDER,
    top: EXPECTED_PAGE_BORDER,
    right: page.right - EXPECTED_PAGE_BORDER,
    bottom: page.bottom - EXPECTED_PAGE_BORDER
  ).freeze
  reference_width = 15.0
  title_with_reference = LatexTesting::Boundary.new(
    left: EXPECTED_PAGE_BORDER,
    top: EXPECTED_PAGE_BORDER,
    width: page.width - (2 * EXPECTED_PAGE_BORDER) - EXPECTED_AREA_MARGIN - reference_width,
    height: 15.0
  ).freeze
  reference = LatexTesting::Boundary.new(
    left: title_with_reference.right + EXPECTED_AREA_MARGIN,
    top: EXPECTED_PAGE_BORDER,
    width: reference_width,
    height: 15.0
  ).freeze

  {
    page: page,
    title: title,
    front_content: front_content,
    back_content: back_content,
    title_with_tolerance: LAYOUT_BOUNDARY_WITH_TOLERANCE.call(title),
    front_content_with_tolerance: LAYOUT_BOUNDARY_WITH_TOLERANCE.call(front_content),
    back_content_with_tolerance: LAYOUT_BOUNDARY_WITH_TOLERANCE.call(back_content),
    title_with_reference: title_with_reference,
    reference: reference
  }.freeze
end

HEADER_COLOR = [0.75, 0, 0].freeze
CONTENT_COLOR = [0, 0, 0.75].freeze
CONTINUATION_COLOR = [0, 0.5, 0].freeze
REFERENCE_COLOR = [0, 0.75, 0, 0.25].freeze

RASTERIZED_PAGE_HAS_NONWHITE_PIXELS = lambda do |pdf_path, page_number, forbidden_title_width: nil|
  Dir.mktmpdir('pnpcards-raster-') do |directory|
    image_path = File.join(directory, 'page.ppm')
    _stdout, stderr, status = Open3.capture3(
      'gs', '-q', '-dSAFER', '-dBATCH', '-dNOPAUSE', '-sDEVICE=ppmraw', '-r300',
      "-dFirstPage=#{page_number}", "-dLastPage=#{page_number}", "-sOutputFile=#{image_path}", pdf_path
    )
    raise "Ghostscript failed to rasterize PDF page #{page_number}: #{stderr}" unless status.success?
    raise "Ghostscript did not produce a raster for PDF page #{page_number}" unless File.file?(image_path)

    image = File.binread(image_path)
    header_position = 0
    header_tokens = []
    header_delimiters = [9, 10, 11, 12, 13, 32, 35]
    while header_tokens.length < 4
      loop do
        raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" if header_position >= image.bytesize

        byte = image.getbyte(header_position)
        if [9, 10, 11, 12, 13, 32].include?(byte)
          header_position += 1
        elsif byte == 35
          header_position += 1 while header_position < image.bytesize && ![10, 13].include?(image.getbyte(header_position))
          raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" if header_position >= image.bytesize
        else
          break
        end
      end

      token_start = header_position
      header_position += 1 while header_position < image.bytesize && !header_delimiters.include?(image.getbyte(header_position))
      raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" if token_start == header_position

      header_tokens << image.byteslice(token_start, header_position - token_start)
    end
    unless header_tokens[0] == 'P6' && header_tokens[1].match?(/\A\d+\z/) &&
           header_tokens[2].match?(/\A\d+\z/) && header_tokens[3] == '255'
      raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}"
    end

    delimiter = image.getbyte(header_position)
    raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" unless [9, 10, 11, 12, 13, 32].include?(delimiter)

    header_position += delimiter == 13 && image.getbyte(header_position + 1) == 10 ? 2 : 1
    expected_pixel_bytes = header_tokens[1].to_i * header_tokens[2].to_i * 3
    pixels = image.byteslice(header_position, expected_pixel_bytes)
    raise "Ghostscript produced an incomplete PPM raster for PDF page #{page_number}" unless pixels&.bytesize == expected_pixel_bytes

    if forbidden_title_width
      width = header_tokens[1].to_i
      points_per_mm = 300.0 / 25.4
      (0...(21.8 * points_per_mm).floor).any? do |y|
        (0...width).any? do |x|
          x_mm = (x + 0.5) / points_per_mm
          y_mm = (y + 0.5) / points_per_mm
          forbidden = y_mm < 4.8 || x_mm < 4.8 ||
                      (y_mm > 20.2 && x_mm < 5.0 + forbidden_title_width) ||
                      (forbidden_title_width == 121.0 && x_mm > 126.2 && x_mm < 127.8)
          offset = 3 * (y * width + x)
          forbidden && pixels.getbyte(offset) < 70 && pixels.getbyte(offset + 1) < 70 && pixels.getbyte(offset + 2) < 70
        end
      end
    else
      pixels.each_byte.any? { |channel| channel < 255 }
    end
  end
end

PAGE_HAS_COLOR_PIXELS = lambda do |pdf_path, page_number, target_r:, target_g:, target_b:, tolerance: 10|
  Dir.mktmpdir('pnpcards-raster-') do |directory|
    image_path = File.join(directory, 'page.ppm')
    _stdout, stderr, status = Open3.capture3(
      'gs', '-q', '-dSAFER', '-dBATCH', '-dNOPAUSE', '-sDEVICE=ppmraw', '-r300',
      "-dFirstPage=#{page_number}", "-dLastPage=#{page_number}", "-sOutputFile=#{image_path}", pdf_path
    )
    raise "Ghostscript failed to rasterize PDF page #{page_number}: #{stderr}" unless status.success?
    raise "Ghostscript did not produce a raster for PDF page #{page_number}" unless File.file?(image_path)

    image = File.binread(image_path)
    header_position = 0
    header_tokens = []
    header_delimiters = [9, 10, 11, 12, 13, 32, 35]
    while header_tokens.length < 4
      loop do
        raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" if header_position >= image.bytesize

        byte = image.getbyte(header_position)
        if [9, 10, 11, 12, 13, 32].include?(byte)
          header_position += 1
        elsif byte == 35
          header_position += 1 while header_position < image.bytesize && ![10, 13].include?(image.getbyte(header_position))
          raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" if header_position >= image.bytesize
        else
          break
        end
      end

      token_start = header_position
      header_position += 1 while header_position < image.bytesize && !header_delimiters.include?(image.getbyte(header_position))
      raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" if token_start == header_position

      header_tokens << image.byteslice(token_start, header_position - token_start)
    end
    unless header_tokens[0] == 'P6' && header_tokens[1].match?(/\A\d+\z/) &&
           header_tokens[2].match?(/\A\d+\z/) && header_tokens[3] == '255'
      raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}"
    end

    delimiter = image.getbyte(header_position)
    raise "Ghostscript produced an invalid PPM raster for PDF page #{page_number}" unless [9, 10, 11, 12, 13, 32].include?(delimiter)

    header_position += delimiter == 13 && image.getbyte(header_position + 1) == 10 ? 2 : 1
    expected_pixel_bytes = header_tokens[1].to_i * header_tokens[2].to_i * 3
    pixels = image.byteslice(header_position, expected_pixel_bytes)
    raise "Ghostscript produced an incomplete PPM raster for PDF page #{page_number}" unless pixels&.bytesize == expected_pixel_bytes

    pixel_bytes = pixels.bytes
    pixel_bytes.each_slice(3).any? do |r, g, b|
      (r - target_r).abs <= tolerance && (g - target_g).abs <= tolerance && (b - target_b).abs <= tolerance
    end
  end
end

PDF_TEST_TEXT_LINE = Struct.new(:text, :boundary)
PDF_TEXT_IN_DRAW_ORDER = lambda do |page|
  processor = HexaPDF::Content::SmartTextExtractor::TextRunProcessor.new
  page.process_contents(processor)
  processor.text_runs.map(&:string).join.gsub(/\s+/, '')
end
PDF_BODY_LINES = lambda do |page, first_marker|
  page.text_lines
  processor = HexaPDF::Content::SmartTextExtractor::TextRunProcessor.new
  page.process_contents(processor)
  runs = processor.text_runs.reject { |run| run.string.empty? }
  start = runs.each_index.find do |index|
    runs[index..].map(&:string).join.gsub(/\s+/, '').start_with?(first_marker)
  end
  raise "Missing body marker #{first_marker}" unless start

  LatexTesting::Assertion::Execution::PDFExecution::TextLineExtractor.new(page).send(:build_lines, runs[start..])
end
PDF_BODY_BOUNDARIES = lambda do |page, first_marker|
  PDF_BODY_LINES.call(page, first_marker).map do |line|
    page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
  end
end
PDF_FORM_XOBJECT_BOUNDARIES = lambda do |page|
  processor_class = Class.new(HexaPDF::Content::Processor) do
    attr_reader :form_boundaries

    def initialize
      super
      @form_boundaries = []
    end

    protected

    def paint_xobject(name)
      xobject = resources.xobject(name)
      if xobject[:Subtype] == :Form
        x1, y1, x2, y2 = xobject[:BBox]
        points = [[x1, y1], [x1, y2], [x2, y1], [x2, y2]].map do |x, y|
          graphics_state.ctm.evaluate(x, y)
        end
        media_box = @page_media_box
        @form_boundaries << LatexTesting::Boundary.new(
          left: points.map(&:first).min - media_box.left,
          top: media_box.top - points.map(&:last).max,
          right: points.map(&:first).max - media_box.left,
          bottom: media_box.top - points.map(&:last).min
        )
      end
      super
    end
  end
  processor = processor_class.new
  processor.instance_variable_set(:@page_media_box, page.box(:media))
  page.process_contents(processor)
  processor.form_boundaries.map do |boundary|
    page.convert_unit(boundary, LatexTesting::TargetUnit::MILLIMETERS)
  end
end
TITLE_TEXT_BOUNDARY_TOLERANCE = LAYOUT_BOUNDARY_TOLERANCE # Millimeters
TITLE_TEXT_BOUNDARY_WITH_TOLERANCE = lambda do |boundary|
  LatexTesting::Boundary.new(
    left: boundary.left - TITLE_TEXT_BOUNDARY_TOLERANCE,
    top: boundary.top - TITLE_TEXT_BOUNDARY_TOLERANCE,
    right: boundary.right + TITLE_TEXT_BOUNDARY_TOLERANCE,
    bottom: boundary.bottom + TITLE_TEXT_BOUNDARY_TOLERANCE
  ).freeze
end
PDF_TEXT_LINE_IN_AREA = lambda do |page, expected_text, left_mm:, right_mm:, top_mm:, bottom_mm:|
  processor = HexaPDF::Content::SmartTextExtractor::TextRunProcessor.new
  page.process_contents(processor)
  media_box = page.box(:media)
  points_per_mm = 72.0 / 25.4
  left = left_mm * points_per_mm - 0.01
  right = right_mm * points_per_mm + 0.01
  top = media_box.top - top_mm * points_per_mm
  bottom = media_box.top - bottom_mm * points_per_mm
  candidates = processor.text_runs.select do |run|
    run.left >= left && run.left < right && run.baseline <= top && run.baseline >= bottom
  end
  runs = nil
  candidates.each_index do |index|
    line = []
    text = ''
    candidates[index..].each do |run|
      break unless line.empty? || (run.baseline - line.first.baseline).abs < 0.01

      line << run
      text += run.string
      break unless expected_text.start_with?(text)

      if text == expected_text
        runs = line
        break
      end
    end
    break if runs
  end
  return nil unless runs

  PDF_TEST_TEXT_LINE.new(
    text: expected_text,
    boundary: LatexTesting::Boundary.new(
      left: runs.map(&:left).min - media_box.left,
      top: media_box.top - runs.map(&:top).max,
      right: runs.map(&:right).max - media_box.left,
      bottom: media_box.top - runs.map(&:bottom).min
    )
  )
end
