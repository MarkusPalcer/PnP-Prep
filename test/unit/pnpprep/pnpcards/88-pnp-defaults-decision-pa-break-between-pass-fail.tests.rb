# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-85

fixture 'PnP-Defaults Decision page break between pass and fail' do
  file '88-pnp-defaults-decision-pa-break-between-pass-fail.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'Page 1 (front) holds condition and pass, fail moves to page 2.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])

    expect(front).to include('Decisionpass-failbreak')
    expect(front).to include('Isthe')
    expect(front).to include('threshold')
    expect(front).to include('reached')
    expect(front).to include('Success')
    expect(front).to include('Thethresholdisreached')

    expect(back).to include('Failure')
    expect(back).to include('Thethresholdisnotreached')
    expect(back).to include('Thegroupmustretreatnow')
  end

  test 'Fail section text does not leak onto the front page.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).not_to include('Failure')
    expect(front).not_to include('retreat')
  end

  test 'Condition and pass text do not leak onto the back page.' do
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])
    expect(back).not_to include('Isthe')
    expect(back).not_to include('Success')
    expect(back).not_to include('thresholdisreached')
  end

  test 'Both pages are visible (front filler/decision, back red fail box).' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(true)
  end
end
