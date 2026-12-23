# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-87

fixture 'PnP-Defaults Decision break before whole decision' do
  file '89-pnp-defaults-decision-pb-break-before-decision.tex'
  build_timeout "1m"

  test('The PDF has two pages (card front and back).') do
    expect(generated_pdf.pages.count).to eq(2)
  end

  test 'The whole decision moves to page 2 when it does not fit on the front.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])

    expect(front).to include('Decisionwhole-blockmove')

    expect(front).not_to include('Shortcondition')
    expect(front).not_to include('Shortpass')
    expect(front).not_to include('Failure')

    expect(back).to include('Shortcondition')
    expect(back).to include('Shortpasstext')
    expect(back).to include('Failure')
    expect(back).to include('Shortfailtext')
  end

  test 'Decision content is not split across the front/back boundary.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])
    %w[Shortcondition Shortpasstext Failure Shortfailtext].each do |token|
      expect(front).not_to include(token)
      expect(back).to include(token)
    end
  end

  test 'Both pages are visible.' do
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 2)).to be(true)
  end
end
