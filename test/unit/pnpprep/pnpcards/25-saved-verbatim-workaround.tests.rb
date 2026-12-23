# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-25

fixture 'Saved Verbatim Workaround' do
  file '25-saved-verbatim-workaround.tex'
  build_timeout "1m"

  test 'Saved fancyvrb content with special characters renders between surrounding card text.' do
    expect(generated_pdf.pages.count).to eq(2)

    text = generated_pdf.pages[0].text_lines.map(&:text).join.gsub(/\s+/, '')
    expect(text).to include('BEFORE-SAVED-VERBATIM', 'saved_a_b%{}\\#$&_^~', 'secondline', 'AFTER-SAVED-VERBATIM')
  end
end
