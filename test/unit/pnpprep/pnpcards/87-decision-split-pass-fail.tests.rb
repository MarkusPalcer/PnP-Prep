# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-82

fixture 'Decision Split Pass Fail' do
  file '87-decision-split-pass-fail.tex'
  test 'Produces a two-sided card.' do
    expect(generated_pdf.pages.count).to eq(2)
  end
  test 'Front page holds the condition, pass and fail sections.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).to include('Frage')
    expect(front).to include('Ja')
    expect(front).to include('Nein')
  end
  test 'Sections render in condition, pass, fail order.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    cond = front.index('Frage')
    pass = front.index('Ja')
    fail = front.index('Nein')
    expect(cond).to be >= 0
    expect(pass).to be > cond
    expect(fail).to be > pass
  end
  test 'Pass body text is present on the front.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).to include('Zielerreichen')
  end
end