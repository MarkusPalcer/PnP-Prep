# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-39

fixture 'Page Limit Exact Break And Structure' do
  file '39-page-limit-exact-break-and-structure.tex'
  build_timeout "1m"
  test 'An exact front with one break and trailing structure remains valid.' do
    expect(generated_pdf.pages.count).to eq(2)
    expect(PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])).to eq('ExactbreakFRONT')
    expect(generated_pdf.pages[1].text_lines.map(&:text)).to eq(['BACK'])
  end
end
