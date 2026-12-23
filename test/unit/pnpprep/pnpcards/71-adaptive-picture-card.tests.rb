# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-72

fixture 'Adaptive Picture Card' do
  file '71-adaptive-picture-card.tex'
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)[:page]

  test 'The adaptive picture alias selects A5 directly instead of an imposed A6 slot.' do
    expect(generated_pdf.pages.count).to eq(2)
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end
    expect(generated_pdf.pages[0].text_lines.map(&:text).join(' '))
      .to include('ADAPTIVE-PICTURE-FRONT')
    expect(generated_pdf.pages[1].resources[:XObject]).not_to be_nil
  end
end
