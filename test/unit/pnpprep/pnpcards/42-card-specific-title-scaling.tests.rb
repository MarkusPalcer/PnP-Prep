# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-42

fixture 'Card Specific Title Scaling' do
  file '42-card-specific-title-scaling.tex'
  build_timeout "1m"

  test 'Short and long titles keep per-card sizes in both orders and through both APIs.' do
    expect(generated_pdf.pages.count).to eq(8)
    pages = generated_pdf.pages
    expected_titles = ['M', 'M' * 28, 'M' * 28, 'M']
    title_boundaries = expected_titles.each_with_index.map do |title, card_index|
      page = pages[card_index * 2]
      title_line = page.text_lines.find { |line| line.text.gsub(/\s+/, '') == title }
      expect(title_line).not_to be_nil
      next if title_line.nil?

      page.convert_unit(title_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    end
    return if title_boundaries.include?(nil)

    expect(title_boundaries[0].height).to be > title_boundaries[1].height
    expect(title_boundaries[3].height).to be > title_boundaries[2].height
    expect(title_boundaries[0].height).to be_within(0.05).of(title_boundaries[3].height)
    expect(title_boundaries[1].height).to be_within(0.05).of(title_boundaries[2].height)
    [1, 3, 5, 7].each { |page_index| expect(pages[page_index].text_lines).to be_empty }
  end
end
