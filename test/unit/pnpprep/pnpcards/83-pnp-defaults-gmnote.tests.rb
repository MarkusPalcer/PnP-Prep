# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-79

fixture 'PnP-Defaults GM Note Command in pnpcards' do
  file '83-pnp-defaults-gmnote.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'GM note command content appears on card front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('GM-Kurznotiz')
    expect(text).to include('Kurze')
    expect(text).to include('Spielleiter-Notiz')
    expect(text).to include('im')
    expect(text).to include('Karteninhalt')
  end

  test 'GM note card back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'GM note front is visible and back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(false)
  end
end
