# encoding: utf-8
# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-81

fixture 'PnP-Defaults Todo Command in pnpcards' do
  file '86-pnp-defaults-todo.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'Todo command content appears on card front.' do
    text = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(text).to include('Todo')
    expect(text).to include('Noch')
    expect(text).to include('zu')
    expect(text).to include('erledigen')
    expect(text).to include('Karten')
    expect(text).to include('prüfen')
  end

  test 'Todo card back is blank.' do
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end

  test 'Todo front is visible and back is raster-white.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(false)
  end
end
