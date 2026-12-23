# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-70

fixture 'A6 Picture Cards' do
  file '69-a6-picture-cards.tex'
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)[:page]

  test 'The environments and shortcuts create one front-text page and one image back each.' do
    expect(generated_pdf.pages.count).to eq(8)
    [
      'A6-PICTURE-ENVIRONMENT-FRONT',
      'A6-PICTURE-ALIAS-FRONT',
      'A6-PICTURE-SHORTCUT-FRONT'
    ].each_with_index do |marker, index|
      front = generated_pdf.pages[index * 2]
      back = generated_pdf.pages[(index * 2) + 1]
      expect(front.text_lines.map(&:text).join(' ')).to include(marker)
      expect(back.text_lines.map(&:text).join(' ')).not_to include(marker)
      expect(back.resources[:XObject]).not_to be_nil
    end
    expect(generated_pdf.pages[6].text_lines.map(&:text).join(' '))
      .to include('Empty picture shortcut')
    expect(generated_pdf.pages[6].text_lines.map(&:text).join(' '))
      .not_to include('Empty picture shortcut FRONT')
    expect(generated_pdf.pages[7].resources[:XObject]).not_to be_nil
  end

  test 'All picture-card pages retain A6 landscape dimensions.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end
  end
end
