# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-60

fixture 'A5 Imposed Adaptive Cards' do
  file '59-a5-imposed-adaptive.tex'
  build_timeout "1m"
  a5_page = BOUNDARIES_FOR_PAGE_SIZE.call(A5_PAGE_SIZE)[:page]

  test 'An A5 card is output immediately while a single A6 card remains pending.' do
    expect(log).to include('A5-IMMEDIATE-PAGES:3')
    first_page = generated_pdf.pages[0]
    expect(first_page.text_lines.map(&:text).join(' ')).to include('A5-IMMEDIATE-FRONT')
    expect(generated_pdf.pages[1].text_lines.map(&:text).join(' ')).to include('A5-IMMEDIATE-BACK')
  end

  test 'A later A6 card completes the imposed pair after the immediate A5 output.' do
    expect(log).to include('A6-PAIR-PAGES:5')
    front_page = generated_pdf.pages[2]
    expect(front_page.text_lines.map(&:text).join(' ')).to include('A6-FIRST-FRONT')
    expect(front_page.text_lines.map(&:text).join(' ')).to include('A6-SECOND-FRONT')
  end

  test 'Explicit-break overflow falls back to A5 without moving the break.' do
    expect(generated_pdf.pages.count).to eq(8)
    [4, 5].each do |index|
      page = generated_pdf.pages[index]
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(a5_page.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(a5_page.height)
    end
    expect(generated_pdf.pages[4].text_lines.map(&:text).join(' ')).to include('FALLBACK-FRONT')
    expect(generated_pdf.pages[5].text_lines.map(&:text).join(' ')).to include('FALLBACK-BACK')
  end

  test 'Natural overflow also falls back to a full-page A5 card.' do
    front_page = generated_pdf.pages[6]
    back_page = generated_pdf.pages[7]
    [front_page, back_page].each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(a5_page.width)
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(a5_page.height)
    end
    expect(front_page.text_lines.map(&:text).join(' ')).to include('NATURAL-FALLBACK')
  end
end
