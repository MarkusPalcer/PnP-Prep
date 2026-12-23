# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-80

fixture 'PnP-Defaults Music Command in pnpcards' do
  file '85-pnp-defaults-music.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'Music command content appears on card front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('Musik')
    expect(text).to include('Abenteuer-Musik')
  end

  test 'Music card back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'Music front is visible and back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(false)
  end
end
