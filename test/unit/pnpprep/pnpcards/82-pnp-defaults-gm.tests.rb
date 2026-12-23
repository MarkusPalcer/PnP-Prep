# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-78

fixture 'PnP-Defaults GM Environment in pnpcards' do
  file '82-pnp-defaults-gm.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'GM environment content appears on card front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('GM-Umgebung')
    expect(text).to include('Dies')
    expect(text).to include('ist')
    expect(text).to include('eine')
    expect(text).to include('Spielleiter-Information')
    expect(text).to include('innerhalb')
    expect(text).to include('einer')
    expect(text).to include('Karte')
  end

  test 'GM card back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'GM front is visible and back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(false)
  end
end
