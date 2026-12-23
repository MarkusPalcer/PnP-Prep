# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-14

fixture 'Reference Near Boundary' do
  file '14-reference-near-boundary.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)
  test('Near-width one- and two-line references compile on their own fronts.') do
    expect(generated_pdf.pages.count).to eq(4)
  end

  test 'Near-width reference text is visible at the right edge of its own reference area.' do
    [[0, 'NEARWIDTHONEBODY', ['WdZ.567']], [2, 'NEARWIDTHTWOBODY', %w[WdZ.567 Wdz.567]]].each do |page_index, body, expected_lines|
      page = generated_pdf.pages[page_index]
      expect(page.text_lines.map { |line| line.text.gsub(/\s+/, '') }).to include(body)
      actual_lines = page.text_lines.select do |line|
        %w[WdZ.567 Wdz.567].include?(line.text.gsub(/\s+/, ''))
      end
      expect(actual_lines.map { |line| line.text.gsub(/\s+/, '') }).to eq(expected_lines)

      actual_lines.each do |line|
        boundary = page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        expect(boundary.left).to be >= boundaries[:reference].left - LAYOUT_BOUNDARY_TOLERANCE
        expect(boundary.right).to be <= boundaries[:reference].right + LAYOUT_BOUNDARY_TOLERANCE
        expect(boundary.right).to be_within(1.5).of(boundaries[:reference].right)
        expect(boundary.top).to be >= boundaries[:reference].top - LAYOUT_BOUNDARY_TOLERANCE
        expect(boundary.bottom).to be <= boundaries[:reference].bottom + LAYOUT_BOUNDARY_TOLERANCE
      end
    end
    [1, 3].each { |page_index| expect(generated_pdf.pages[page_index].text_lines).to be_empty }
  end
end
