# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-76

fixture 'A4 Imposed Picture Card' do
  file '75-a4-picture-card.tex'
  expected_page_size = { width: 297.0, height: 210.0 }

  test 'The adaptive picture alias uses a full A5 pair before A4 imposition.' do
    expect(generated_pdf.pages.count).to eq(2)
    generated_pdf.pages.each do |page|
      expect(page.convert_unit(page.boundary.width, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size[:width])
      expect(page.convert_unit(page.boundary.height, LatexTesting::TargetUnit::MILLIMETERS))
        .to be_within(LAYOUT_BOUNDARY_TOLERANCE).of(expected_page_size[:height])
    end

    image = PDF_FORM_XOBJECT_BOUNDARIES.call(generated_pdf.pages[1]).max_by do |boundary|
      boundary.width * boundary.height
    end
    expect(image).not_to be_nil
    return if image.nil?

    expect(image.width).to be_within(0.5).of(112.5)
    expect(image.height).to be_within(0.5).of(200.0)
    expect(image.left).to be > 148.5
    expect(image.right).to be < 297.0
    expect(image.top).to be_within(0.5).of(5.0)
  end
end
