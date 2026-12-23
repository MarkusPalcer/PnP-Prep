# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-07

fixture 'Card Reference State' do
  file '07-card-reference-state.tex'
  build_timeout "1m"

  test 'Missing, empty, whitespace-only, and relax-only references are absent.' do
    expect(log.scan(/^CARD-REFERENCE:ABSENT$/)).to eq(Array.new(5, 'CARD-REFERENCE:ABSENT'))
  end

  test 'Visible, formatted, macro-generated, and command references are present per card.' do
    expect(log).to include(
      'CARD-REFERENCE:PRESENT:Visible reference',
      'CARD-REFERENCE:PRESENT:\\textbf {Formatted reference}',
      'CARD-REFERENCE:PRESENT:\\VisibleReference ',
      'CARD-REFERENCE:PRESENT:Command reference',
      'CARD-REFERENCE:PRESENT:First reference',
      'CARD-REFERENCE:ABSENT',
      'CARD-REFERENCE:PRESENT:Second reference'
    )
  end
end
