# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-86

fixture 'Decision Multi Pass Order' do
  file '89-decision-multi-pass-order.tex'
  test 'Produces a two-sided card.' do
    expect(generated_pdf.pages.count).to eq(2)
  end
  test 'Front page holds condition, both passes and the fail.' do
    front = generated_pdf.pages[0].text_lines.map(&:text).join
    expect(front).to include('Frage')
    expect(front).to include('Ja')
    expect(front).to include('Schnell')
    expect(front).to include('Nein')
  end
  test 'Passes render in source order before the fail.' do
    front = generated_pdf.pages[0].text_lines.map(&:text).join
    cond = front.index('Frage')
    pass1 = front.index('Ja')
    pass2 = front.index('Schnell')
    fail = front.index('Nein')
    expect(cond).to be >= 0
    expect(pass1).to be > cond
    expect(pass2).to be > pass1
    expect(fail).to be > pass2
  end
  test 'Both pass bodies are present.' do
    front = generated_pdf.pages[0].text_lines.map(&:text).join
    expect(front).to include('weitergehen')
    expect(front).to include('unterwegs')
  end
  test 'Fail body is present after the passes.' do
    front = generated_pdf.pages[0].text_lines.map(&:text).join
    expect(front).to include('umkehren')
  end
end