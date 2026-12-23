# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-84

fixture 'Decision Tall Moves To Back' do
  file '88-decision-tall-moves-to-back.tex'
  test 'Produces a two-sided card.' do
    expect(generated_pdf.pages.count).to eq(2)
  end
  test 'Front page holds only the card title, not the decision.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).not_to include('Frage')
    expect(front).not_to include('verspetet')
  end
  test 'Back page holds the full decision.' do
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])
    expect(back).to include('Frage')
    expect(back).to include('Zielerreichen')
    expect(back).to include('DerZugkommtverspetetan')
  end
  test 'Back page keeps the pass and fail sections.' do
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])
    expect(back).to include('Ja')
    expect(back).to include('Nein')
  end
  test 'The whole decision is not split across the two pages.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[1])
    expect(front).not_to include('Frage')
    expect(back).to include('Frage')
  end
end