# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-77

fixture 'PnP-Defaults Panel Environment in pnpcards' do
  file '81-pnp-defaults-panel.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'Panel content appears on card front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('Panel')
    expect(text).to include('Panel-Titel')
    expect(text).to include('Panel-Inhalt')
    expect(text).to include('in')
    expect(text).to include('einer')
    expect(text).to include('pnpcards-Karte')
  end

  test 'Panel card back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'Panel front is visible and back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(false)
  end

  test 'Color names are not displayed as text on the card front' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).not_to include('PergamentHell')
    expect(text).not_to include('PergamentDunkel')
  end

  test 'Panel background color is rendered on the card front' do
    expect(PAGE_HAS_COLOR_PIXELS.call(
             pdf_path, 1,
             target_r: 245, target_g: 238, target_b: 220,
             tolerance: 10
           )).to be(true)
  end
end
