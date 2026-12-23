# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-54

fixture 'Title Tiny Dimensions' do
  file '53-title-tiny-dimensions.tex'
  build_timeout "1m"

  test 'A single scaled point grows to fill its nonzero dimension without arithmetic overflow.' do
    expect(generated_pdf.pages.count).to eq(4)
    widths = log.scan(/TINY-TITLE-WIDTH-\d+:([\d.]+)pt/).flatten.map(&:to_f)
    heights = log.scan(/TINY-TITLE-HEIGHT-\d+:([\d.]+)pt/).flatten.map(&:to_f)
    expect(widths.length).to eq(2)
    expect(heights.length).to eq(2)
    expect(widths[0]).to be_within(0.01).of(138.0 * 72.27 / 25.4)
    expect(heights[0]).to eq(0.0)
    expect(widths[1]).to eq(0.0)
    expect(heights[1]).to be_within(0.01).of(15.0 * 72.27 / 25.4)
  end
end
