# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-22

fixture 'Title Height Fitting With Reference' do
  file '22-title-too-high-with-reference.tex'
  build_timeout "1m"

  test 'A referenced title 0.1 mm higher than its area is scaled to fit.' do
    expect(generated_pdf.pages.count).to eq(2)
    expect(generated_pdf.pages[0].text_lines.map(&:text).join.gsub(/\s+/, '')).to include('Ref')
    expect(RASTERIZED_PAGE_HAS_NONWHITE_PIXELS.call(pdf_path, 1)).to be(true)
    expect(generated_pdf.pages[1].text_lines).to be_empty
  end
end
