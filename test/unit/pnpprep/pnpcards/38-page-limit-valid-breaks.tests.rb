# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-38

fixture 'Page Limit Valid Breaks' do
  file '38-page-limit-valid-breaks.tex'
  build_timeout "1m"
  test 'Empty cards and single beginning or ending breaks stay on their own two pages.' do
    expect(generated_pdf.pages.count).to eq(10)
    pages = generated_pdf.pages.map { |page| PDF_TEXT_IN_DRAW_ORDER.call(page) }
    expect(pages).to eq(['Beginning', 'STARTBACK', 'EndingFRONTEND', '', 'Empty', '',
                         'MiddleFRONTMIDDLE', 'BACKMIDDLE', 'AfterAFTERCONTENT', ''])
  end
end
