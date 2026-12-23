# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-31

fixture 'Page Limit Shrinkable Glue' do
  file '31-page-limit-shrinkable-glue.tex'
  build_timeout "1m"
  test 'Shrinkable spacing at the boundary remains valid.' do
    expect(generated_pdf.pages.count).to eq(2)
    expect(PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[0])).to eq('ShrinkableSHRINKTOPSHRINKBOTTOM')
    expect(generated_pdf.pages[1].text_lines.map(&:text)).to eq(['BACKCONTENT'])
  end
end
