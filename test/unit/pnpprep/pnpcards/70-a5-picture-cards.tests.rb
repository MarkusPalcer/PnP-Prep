# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-71

fixture 'A5 Picture Cards' do
  file '70-a5-picture-cards.tex'
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)[:page]

  test 'The A5 environment and shortcut create text fronts and image backs.' do
    expect(generated_pdf.pages.count).to eq(4)
    ['A5-PICTURE-ENVIRONMENT-FRONT', 'A5-PICTURE-SHORTCUT-FRONT'].each_with_index do |marker, index|
      front_index = index * 2
      front = generated_pdf.pages[front_index]
      back = generated_pdf.pages[front_index + 1]
      expect(front.text_lines.map(&:text).join(' ')).to include(marker)
      expect(back.text_lines.map(&:text).join(' ')).not_to include(marker)
      expect(back.resources[:XObject]).not_to be_nil
    end
  end

  test 'All picture-card pages retain A5 portrait dimensions.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end
  end
end
