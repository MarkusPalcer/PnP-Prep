# requirement: REQ-107
fixture 'GM Rules' do
  file '01-gm-rules.tex'
  test 'Compiles successfully' do
  end
  manual_test 'The gm paragraph has one vertical rule to the left of its text and no visible box edges.'
  manual_test 'A multiline gm paragraph keeps its rule aligned beside the paragraph.'
  manual_test 'gmnote still displays its text with the gm rule.'
  manual_test 'gmitem places a vertical rule immediately to the left of the standard itemize bullet.'
  manual_test 'Consecutive gmitem rules form one visually uninterrupted vertical line.'
  manual_test 'An ordinary item in the same itemize environment retains its standard bullet and has no rule.'
  test 'The rule between consecutive gmitems has no pixel gaps' do
    page = generated_pdf.pages.first
    first_item = page.text_lines.find { |line| line.text.include?('first ruled item') }
    last_item = page.text_lines.find { |line| line.text.include?('third ruled item') }
    raise('Could not find the first and last consecutive gmitem text lines') unless first_item && last_item

    image = page.to_image(dpi: 300)
    points_to_pixels = 300.0 / 72
    x_start = ((first_item.boundary.left - 12) * points_to_pixels).floor
    x_end = ((first_item.boundary.left - 1) * points_to_pixels).ceil
    first_center = (first_item.boundary.top + first_item.boundary.bottom) / 2
    last_center = (last_item.boundary.top + last_item.boundary.bottom) / 2
    y_start = (first_center * points_to_pixels).floor
    y_end = (last_center * points_to_pixels).ceil

    raise('GM rule scan bounds are outside the raster image') unless
      x_start >= 0 && x_end < image.width && y_start >= 0 && y_end < image.height

    missing_rows = (y_start..y_end).reject do |row|
      (x_start..x_end).any? { |column| ChunkyPNG::Color.r(image[column, row]) < 64 }
    end

    raise("The GM rule has gaps across consecutive items at raster rows #{missing_rows}") unless missing_rows.empty?
  end
  test 'Itemize bullets have equal vertical spacing' do
    page = generated_pdf.pages.first
    item_texts = [
      'pre-item',
      'ordinary item retains',
      'first ruled item',
      'second ruled item',
      'third ruled item',
      'regular item after',
      'post-item'
    ]
    item_lines = item_texts.map do |text|
      page.text_lines.find { |line| line.text.include?(text) }
    end
    raise('Could not find every itemize item text line') if item_lines.any?(&:nil?)

    item_centers = item_lines.map { |line| (line.boundary.top + line.boundary.bottom) / 2 }
    distances = item_centers.each_cons(2).map { |first, second| second - first }

    raise("Itemize items have inconsistent vertical spacing: #{distances}") if distances.max - distances.min > 1
  end
end
