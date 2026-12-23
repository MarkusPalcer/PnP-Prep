# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-58

fixture 'A5 Card API' do
  file '57-a5-card.tex'
  build_timeout "1m"
  expected_page_size = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)[:page]

  test 'The environment, shortcut, and card alias each produce a two-sided card.' do
    expect(generated_pdf.pages.count).to eq(6)
    expect(generated_pdf.pages[0].text_lines.map(&:text).join(' ')).to include('A5-ENVIRONMENT-FRONT')
    expect(generated_pdf.pages[1].text_lines.map(&:text).join(' ')).to include('A5-ENVIRONMENT-BACK')
    expect(generated_pdf.pages[2].text_lines.map(&:text).join(' ')).to include('SHORTCUTBODY')
    expect(generated_pdf.pages[4].text_lines.map(&:text).join(' ')).to include('ALIASBODY')
  end

  test 'All cards use full A5 portrait pages.' do
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size.height)
    end
  end
end
