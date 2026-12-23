# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-12

fixture 'Reference Page Splitting' do
  file '12-reference-page-splitting.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'References remain on their own fronts for explicit and natural breaks.' do
    expect(generated_pdf.pages.count).to eq(16)
    8.times do |card|
      front = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[card * 2])
      back = PDF_TEXT_IN_DRAW_ORDER.call(generated_pdf.pages[card * 2 + 1])
      expect(front).to include('Ref123', 'CONTENTLINE01')
      expect(back).not_to include('Ref123')
      expect(back).to include(card.even? ? 'CONTENTLINE03' : 'CONTENTLINE12')
    end
  end

  test 'Both APIs and debug mode preserve all text and positions on each side.' do
    [[0, 4], [2, 6], [0, 8], [2, 10], [4, 12], [6, 14]].each do |first, second|
      [0, 1].each do |offset|
        left_page = generated_pdf.pages[first + offset]
        right_page = generated_pdf.pages[second + offset]
        left_lines = left_page.text_lines
        right_lines = right_page.text_lines
        expect(right_lines.map(&:text)).to eq(left_lines.map(&:text))
        left_lines.zip(right_lines).each do |left, right|
          left_boundary = left_page.convert_unit(left.boundary, LatexTesting::TargetUnit::MILLIMETERS)
          right_boundary = right_page.convert_unit(right.boundary, LatexTesting::TargetUnit::MILLIMETERS)
          %i[left top right bottom].each do |edge|
            expect(right_boundary[edge]).to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(left_boundary[edge])
          end
        end
      end
    end
  end

  test 'Every content line is preserved in order within its front or back area.' do
    [0, 2].each do |front_index|
      front = generated_pdf.pages[front_index]
      back = generated_pdf.pages[front_index + 1]
      expected = front_index.zero? ? 4 : 12
      text = [front, back].map { |page| PDF_TEXT_IN_DRAW_ORDER.call(page) }.join
      expect(text.scan(/CONTENTLINE\d\d/)).to eq((1..expected).map { |i| format('CONTENTLINE%02d', i) })
      (1..expected).each do |number|
        marker = format('CONTENTLINE%02d', number)
        lines = [front, back].each_with_index.filter_map do |page, index|
          line = PDF_TEXT_LINE_IN_AREA.call(
            page, marker, left_mm: 5.0, right_mm: 143.0, top_mm: index.zero? ? 22.0 : 5.0, bottom_mm: 100.0
          )
          next unless line

          area = index.zero? ? boundaries[:front_content_with_tolerance] : boundaries[:back_content_with_tolerance]
          expect(page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)).to be_within(area)
          line
        end
        expect(lines.length).to eq(1)
      end
    end
  end
end
