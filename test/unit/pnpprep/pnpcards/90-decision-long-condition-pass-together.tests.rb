# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-88

fixture 'Decision Long Condition Pass Together' do
  file '90-decision-long-condition-pass-together.tex'
  test 'Produces a two-sided card.' do
    expect(generated_pdf.pages.count).to eq(2)
  end
  test 'Front page holds the long condition.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).to include('langeWeg')
  end
  test 'Front page holds the pass so the condition is not stranded alone.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    cond = front.index('langeWeg')
    pass = front.index('Ja')
    expect(cond).to be >= 0
    expect(pass).to be > cond
  end
  test 'Fail section is present after the pass.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).to include('Nein')
    expect(front.index('Nein')).to be > front.index('Ja')
  end
  test 'The decision content stays together on the front page.' do
    front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])
    expect(front).to include('Frage')
    expect(front).to include("durchziehen")
  end
end