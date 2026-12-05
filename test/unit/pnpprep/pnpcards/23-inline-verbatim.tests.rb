# frozen_string_literal: true

require_relative 'helpers'

fixture 'Inline Verbatim' do
  file '23-inline-verbatim.tex'

  test 'Inline verbatim preserves special characters and renders after the complete body is read.' do
    expect(generated_pdf.pages.count).to eq(2)

    text = generated_pdf.pages[0].text_lines.map(&:text).join.gsub(/\s+/, '')
    expect(text).to include('BEFOREMARKER', 'a_b%{}\\#$&_^~', 'AFTERMARKER')
    expect(log.index('CARD-BODY-COMPLETE')).to be < log.index('CARD-OUTPUT-BEGIN')
  end
end
