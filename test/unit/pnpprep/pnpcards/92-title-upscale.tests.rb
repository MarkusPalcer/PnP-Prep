# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-93

fixture 'Title upscale beyond natural size' do
  file '92-title-upscale.tex'
  build_timeout "1m"

  test 'A short title is upscaled beyond its natural size; there is no maximum scale cap.' do
    expect(generated_pdf.pages.count).to eq(2)
    natural = log[/TITLE-UPSCALE-NATURAL-HEIGHT:([\d.]+pt)/, 1].to_f
    scaled = log[/TITLE-UPSCALE-SCALED-HEIGHT:([\d.]+pt)/, 1].to_f
    expect(natural).to be > 0
    expect(scaled).to be > 0
    # Upscaling happened: the scaled title exceeds its natural (unscaled) height.
    expect(scaled).to be > natural
    # The scaled title fills the 15 mm title area (no cap at the natural size).
    expect(scaled).to be_within(1.0).of(15.0 * 72.0 / 25.4)
  end
end
