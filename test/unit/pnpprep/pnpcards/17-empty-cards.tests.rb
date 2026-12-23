# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-17

fixture 'Empty Cards' do
  file '17-empty-cards.tex'
  build_timeout "1m"

  test 'Fully empty cards from both APIs each retain their own front and back pages.' do
    expect(generated_pdf.pages.count).to eq(24)
    [2, 4, 6, 8, 14, 16, 18, 20].each do |index|
      expect(generated_pdf.pages[index].text_lines).to be_empty
      expect(generated_pdf.pages[index + 1].text_lines).to be_empty
    end
    [[0, 'Before'], [10, 'After'], [12, 'Debugbefore'], [22, 'Debugafter']].each do |index, title|
      expect(PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[index])).to eq(title + 'Body')
      expect(generated_pdf.pages[index + 1].text_lines).to be_empty
    end
  end
end
