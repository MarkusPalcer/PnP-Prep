# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-24

fixture 'Supported Card Contents' do
  file '24-supported-card-contents.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'Both APIs preserve text, paragraphs, formatting, lists, and tables in card order.' do
    expect(generated_pdf.pages.count).to eq(8)

    expected_titles = ['Environment without reference', 'Command with reference',
                       'Command without reference', 'Environment with reference']
    expected_references = [nil, 'Ref 123', nil, 'Ref 456']
    expected_markers = ['TEXT INTRODUCTION', 'SECOND PARAGRAPH', 'BOLD CONTENT MARKER',
                        'LIST ITEM ALPHA', 'LIST ITEM BRAVO', 'TABLE LEFT', 'TABLE RIGHT',
                        'IMAGE-LEFT', 'IMAGE-RIGHT', 'CONTENT FINISH']
    front_indices = [0, 2, 4, 6]

    front_indices.each_with_index do |page_index, card_index|
      front = generated_pdf.pages[page_index]
      back = generated_pdf.pages[page_index + 1]
      lines = PDF_BODY_LINES.call(front, 'TEXTINTRODUCTION')
      normalized_text = PDF_TEXT_IN_DRAW_ORDER.call(front)

      expect(normalized_text).to include(expected_titles[card_index].gsub(/\s+/, ''))
      if expected_references[card_index]
        expect(normalized_text).to include(expected_references[card_index].gsub(/\s+/, ''))
      else
        expect(normalized_text).not_to include('Ref123', 'Ref456')
      end
      expected_markers.each { |marker| expect(normalized_text).to include(marker.gsub(/\s+/, '')) }
      expect(expected_markers.map { |marker| normalized_text.index(marker.gsub(/\s+/, '')) })
        .to eq(expected_markers.map { |marker| normalized_text.index(marker.gsub(/\s+/, '')) }.sort)
      expect(back.text_lines).to be_empty

      lines.each do |line|
        boundary = front.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        expect(boundary).to be_within(boundaries[:front_content_with_tolerance])
      end
    end

    baseline_lines = PDF_BODY_LINES.call(generated_pdf.pages[0], 'TEXTINTRODUCTION')
    front_indices.drop(1).each do |page_index|
      lines = PDF_BODY_LINES.call(generated_pdf.pages[page_index], 'TEXTINTRODUCTION')
      expect(lines.map(&:text)).to eq(baseline_lines.map(&:text))
      lines.zip(baseline_lines).each do |line, baseline_line|
        boundary = generated_pdf.pages[page_index].convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        baseline_boundary = generated_pdf.pages[0].convert_unit(baseline_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        %i[left top right bottom].each do |edge|
          expect(boundary[edge]).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(baseline_boundary[edge])
        end
      end
    end
  end

  test 'All pages from both APIs retain A6 landscape dimensions.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].height)
    end
  end

  test 'A printed front is visible and every short-card back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    [2, 4, 6, 8].each do |page_number|
      expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, page_number)).to be(false)
    end
  end

  test 'The included PDF image is placed in the card body with its visible width reflected between text markers.' do
    page = generated_pdf.pages[0]
    xobjects = page.resources[:XObject]
    expect(xobjects).not_to be_nil
    expect(xobjects.to_hash.values.any? { |object| object[:Subtype] == :Form }).to be(true)

    image_line = page.text_lines.find do |line|
      line.text.include?('IMAGE-LEFT') && line.text.include?('IMAGE-RIGHT')
    end
    expect(image_line).not_to be_nil
    return if image_line.nil?

    boundary = page.convert_unit(image_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(boundary.width).to be > 50.0
  end
end
