# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-05

fixture 'Debug Frame Equivalence' do
  file '05-debug-frame-equivalence.tex'
  build_timeout "1m"

  test 'Normal and debug cards have identical text lines and positions.' do
    expect(generated_pdf.pages.count).to eq(16)

    (0..7).each do |page_index|
      normal_page = generated_pdf.pages[page_index]
      debug_page = generated_pdf.pages[page_index + 8]
      normal_lines = normal_page.text_lines
      debug_lines = debug_page.text_lines

      expect(debug_lines.map(&:text)).to eq(normal_lines.map(&:text))
      expect(debug_lines.count).to eq(normal_lines.count)

      normal_lines.zip(debug_lines).each do |normal_line, debug_line|
        normal_boundary = normal_page.convert_unit(normal_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
        debug_boundary = debug_page.convert_unit(debug_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)

        %i[left top right bottom].each do |edge|
          matcher = be_within(LAYOUT_BOUNDARY_TOLERANCE).of(normal_boundary[edge])
          expect(debug_boundary[edge]).to matcher, "#{normal_line.text} #{edge}"
        end
      end
    end
  end

  test 'The Card command and card environment have identical text lines and positions.' do
    [[0, 4], [2, 6], [8, 12], [10, 14]].each do |command_page_index, environment_page_index|
      [0, 1].each do |page_offset|
        command_page = generated_pdf.pages[command_page_index + page_offset]
        environment_page = generated_pdf.pages[environment_page_index + page_offset]
        command_lines = command_page.text_lines
        environment_lines = environment_page.text_lines

        expect(environment_lines.map(&:text)).to eq(command_lines.map(&:text))
        expect(environment_lines.count).to eq(command_lines.count)

        command_lines.zip(environment_lines).each do |command_line, environment_line|
          command_boundary = command_page.convert_unit(command_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)
          environment_boundary = environment_page.convert_unit(environment_line.boundary, LatexTesting::TargetUnit::MILLIMETERS)

          %i[left top right bottom].each do |edge|
            matcher = be_within(LAYOUT_BOUNDARY_TOLERANCE).of(command_boundary[edge])
            expect(environment_boundary[edge]).to matcher, "#{command_line.text} #{edge}"
          end
        end
      end
    end
  end
end
