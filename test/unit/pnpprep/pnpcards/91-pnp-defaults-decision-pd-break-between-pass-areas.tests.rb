# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-91

fixture 'PnP-Defaults Decision multiple passes and fail split' do
  file '91-pnp-defaults-decision-pd-break-between-pass-areas.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'All pass entries stay on the front and the fail section moves to the back.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])

    expect(front).to include('Decisionmulti-passsplit')
    expect(front).to include('First')
    expect(front).to include('Firstlineone')
    expect(front).to include('Second')
    expect(front).to include('Secondlineone')
    expect(front).not_to include('Failure')
    expect(front).not_to include('Thethresholdisnotreached')

    expect(back).to include('Failure')
    expect(back).to include('Thethresholdisnotreached')
  end

  test 'Both pages are visible.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(true)
  end
end
