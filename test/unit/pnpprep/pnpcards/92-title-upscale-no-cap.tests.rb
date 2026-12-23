# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-92

fixture 'Title Upscale No Cap' do
  file '92-title-upscale-no-cap.tex'

  test 'Short title scales up well beyond a normal line to fill the title box, proving no upper cap.' do
    page = generated_pdf.pages[0]
    short = PDF_TEXT_LINE_IN_AREA.call(page, 'M', left_mm: 5.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 30.0)
    expect(short).not_to be_nil
    return if short.nil?
    boundary = page.convert_unit(short.boundary, LatexTesting::TargetUnit::MILLIMETERS)
    expect(boundary.height).to be > 12.0
  end

  test 'Long title scales down and stays shorter than the upscaled short title.' do
    short_page = generated_pdf.pages[0]
    long_page = generated_pdf.pages[2]
    short = PDF_TEXT_LINE_IN_AREA.call(short_page, 'M', left_mm: 5.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 30.0)
    long = PDF_TEXT_LINE_IN_AREA.call(long_page, 'LongTitleM', left_mm: 5.0, right_mm: 143.0, top_mm: 5.0, bottom_mm: 30.0)
    expect(short).not_to be_nil
    expect(long).not_to be_nil
    return if short.nil? || long.nil?
    short_h = short_page.convert_unit(short.boundary, LatexTesting::TargetUnit::MILLIMETERS).height
    long_h = long_page.convert_unit(long.boundary, LatexTesting::TargetUnit::MILLIMETERS).height
    expect(long_h).to be < short_h
  end
end