# encoding: utf-8
# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-83

fixture 'PnP-Defaults Decision Environment in pnpcards' do
  file '87-pnp-defaults-decision.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'Decision environment content appears on card front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('Entscheidung')
    expect(text).to include('Schafft')
    expect(text).to include('die')
    expect(text).to include('Gruppe')
    expect(text).to include('die')
    expect(text).to include('Hürde')
    expect(text).to include('Erfolg')
    expect(text).to include('Die')
    expect(text).to include('Gruppe')
    expect(text).to include('überwindet')
    expect(text).to include('die')
    expect(text).to include('Hürde')
    expect(text).to include('Misserfolg')
    expect(text).to include('Die')
    expect(text).to include('Gruppe')
    expect(text).to include('scheitert')
    expect(text).to include('an')
    expect(text).to include('der')
    expect(text).to include('Hürde')
  end

  test 'Decision card back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'Decision front is visible and back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(false)
  end
end
