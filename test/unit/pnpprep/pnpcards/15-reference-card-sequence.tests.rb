# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-15

fixture 'Reference Card Sequence' do
  file '15-reference-card-sequence.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)
  test 'Each card has only its own reference and reference frame, never on the back.' do
    expect(generated_pdf.pages.count).to eq(18)
    expected = [nil, nil, nil, nil, 'Alpha', 'Bravo', 'MacroRef', nil, 'Charlie']
    titles = %w[One Two Three Four Five Six Seven Eight Nine]
    expected.each_with_index do |reference, index|
      front = generated_pdf.pages[index * 2]
      back = generated_pdf.pages[index * 2 + 1]
      expect(PDF_TEXT_IN_DRAW_ORDER.call(front)).to eq(titles[index] + reference.to_s + 'Body')
      expect(front.frames.count { |frame| frame.color == REFERENCE_COLOR }).to eq(reference.nil? ? 0 : 1)
      expect(back.text_lines).to be_empty
      expect(back.frames.count { |frame| frame.color == REFERENCE_COLOR }).to eq(0)
    end
  end

  test 'All pages in the normal and debug reference sequence retain A6 landscape dimensions.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(boundaries[:page].height)
    end
  end

  test 'A printed debug front is visible and all short-card backs are raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    (2..18).step(2) do |page_number|
      expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, page_number)).to be(false)
    end
  end
end
