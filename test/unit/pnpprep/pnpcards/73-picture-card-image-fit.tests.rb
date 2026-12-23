# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-74

fixture 'Picture Card Image Fit' do
  file '73-picture-card-image-fit.tex'
  back_content = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)[:back_content]
  tolerance = 0.5

  test 'Landscape and portrait images are maximized proportionally and centered in the back area.' do
    wide = PDF_FORM_XOBJECT_BOUNDARIES.call(generated_pdf.pages[1]).max_by { |boundary| boundary.width * boundary.height }
    tall = PDF_FORM_XOBJECT_BOUNDARIES.call(generated_pdf.pages[3]).max_by { |boundary| boundary.width * boundary.height }
    expect(wide).not_to be_nil
    expect(tall).not_to be_nil
    return if [wide, tall].any?(&:nil?)

    expect(wide.width).to be_within(tolerance).of(back_content.width)
    expect(wide.height).to be_within(tolerance).of(back_content.width * 9.0 / 16.0)
    expect(wide.left).to be_within(tolerance).of(back_content.left)
    expect(wide.top).to be_within(tolerance).of(back_content.top + (back_content.height - wide.height) / 2)

    expect(tall.height).to be_within(tolerance).of(back_content.height)
    expect(tall.width).to be_within(tolerance).of(back_content.height * 9.0 / 16.0)
    expect(tall.left).to be_within(tolerance).of(back_content.left + (back_content.width - tall.width) / 2)
    expect(tall.top).to be_within(tolerance).of(back_content.top)
  end
end
