# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-04

fixture 'Card Environment' do
  file '03-card-environment.tex'
  build_timeout "1m"
  test('The PDF has four pages.') { expect(generated_pdf.pages.count).to eq(4) }

  test 'Card one front contains its title and both content markers only.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('CardOne')
    expect(text).to include('CARDONEFIRSTMARKER', 'CARDONESECONDMARKER')
    expect(text).not_to include('CARDTWOFIRSTMARKER', 'CARDTWOSECONDMARKER')
  end

  test 'Card one back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'Card two front contains its title and both content markers only.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[2])
    expect(text).to include('CardTwo')
    expect(text).to include('CARDTWOFIRSTMARKER', 'CARDTWOSECONDMARKER')
    expect(text).not_to include('CARDONEFIRSTMARKER', 'CARDONESECONDMARKER')
  end

  test 'Card two back is blank.' do
    expect(generated_pdf.pages[3].text_lines).to be_empty
  end

  test 'A printed front is visible and both short-card backs are raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    [2, 4].each do |page_number|
      expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, page_number)).to be(false)
    end
  end
end
