# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-26

fixture 'Page Limit Boundary' do
  file '26-page-limit-boundary.tex'
  build_timeout "1m"
  boundaries = BOUNDARIES_FOR_PAGE_SIZE.call(A6_PAGE_SIZE)

  test 'Exactly two pages contain all boundary markers in order.' do
    expect(generated_pdf.pages.count).to eq(2)
    expect(generated_pdf.pages[0].text_lines.map(&:text)).to eq(%w[Boundary FRONTTOP FRONTBOTTOM])
    expect(generated_pdf.pages[1].text_lines.map(&:text)).to eq(%w[BACKTOP BACKBOTTOM])
  end

  test 'Each marker remains within its respective page area.' do
    generated_pdf.pages.each_with_index do |page, index|
      area = index.zero? ? boundaries[:front_content_with_tolerance] : boundaries[:back_content_with_tolerance]
      page.text_lines.select { |line| line.text.start_with?('FRONT', 'BACK') }.each do |line|
        expect(page.convert_unit(line.boundary, LatexTesting::TargetUnit::MILLIMETERS)).to be_within(area)
      end
    end
  end

  requires_log 'BOUNDARY-FRONT-EXACT'
  requires_log 'BOUNDARY-BACK-EXACT'
end
