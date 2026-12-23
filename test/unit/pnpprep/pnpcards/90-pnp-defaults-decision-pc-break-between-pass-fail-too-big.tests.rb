# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-89

fixture 'PnP-Defaults Decision no break between condition and pass' do
  file '90-pnp-defaults-decision-pc-break-between-pass-fail-too-big.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'The condition is not stranded on the front when pass does not fit after it.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])

    # The condition alone would fit at the bottom of the front, but because the
    # pass area does not fit after it, the condition must not be left alone on
    # the front page; the whole decision moves to the back.
    expect(front).to include('Decisionconditionstrandingprevention')
    expect(front).not_to include('Isthe')
    expect(front).not_to include('Success')
    expect(front).not_to include('Failure')

    expect(back).to include('Isthe')
    expect(back).to include('Success')
    expect(back).to include('Thethresholdisreached')
    expect(back).to include('Failure')
    expect(back).to include('Thethresholdisnotreached')
  end

  test 'Both pages are visible.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(true)
  end
end
