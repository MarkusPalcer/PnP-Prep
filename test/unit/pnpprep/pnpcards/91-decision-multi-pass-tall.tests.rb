# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-90

fixture 'Decision Multi Pass Tall' do
  file '91-decision-multi-pass-tall.tex'
  test 'Produces a two-sided card.' do
    expect(generated_pdf.pages.count).to eq(2)
  end
  test 'The decision content is present on one of the pages.' do
    combined = generated_pdf.pages.map { |p| PDF_TEXT_IN_DRAW_ORDER.call(p) }.join
    expect(combined).to include('Frage')
    expect(combined).to include('Ja')
    expect(combined).to include('Schnell')
    expect(combined).to include('Nein')
  end
  test 'Passes render in source order before the fail.' do
    combined = generated_pdf.pages.map { |p| PDF_TEXT_IN_DRAW_ORDER.call(p) }.join
    pass1 = combined.index('Ja')
    pass2 = combined.index('Schnell')
    fail = combined.index('Nein')
    expect(pass1).to be >= 0
    expect(pass2).to be > pass1
    expect(fail).to be > pass2
  end
  test 'Both tall pass bodies are present.' do
    combined = generated_pdf.pages.map { |p| PDF_TEXT_IN_DRAW_ORDER.call(p) }.join
    expect(combined).to include('verkurzt')
    expect(combined).to include('unterwegs')
  end
end