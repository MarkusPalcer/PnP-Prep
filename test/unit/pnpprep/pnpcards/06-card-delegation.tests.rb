# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-06

fixture 'Card Delegation' do
  file '06-card-delegation.tex'
  build_timeout "1m"

  test 'The Card command preserves legacy calls and delegates its optional reference, title, and content.' do
    begin_marker = 'CARD-DELEGATION-BEGIN:Delegation title'
    end_marker = 'CARD-DELEGATION-END:Delegation title'

    expect(log).to include(
      'CARD-DELEGATION-REFERENCE:',
      'CARD-DELEGATION-BEGIN:Legacy title',
      'CARD-DELEGATION-END:Legacy title',
      'CARD-DELEGATION-REFERENCE:Delegation reference',
      begin_marker,
      end_marker
    )
    expect(log.index(begin_marker)).to be < log.index(end_marker)
    expect(generated_pdf.pages.flat_map(&:text_lines).map(&:text).join).to include(
      'LEGACYCONTENTMARKER', 'DELEGATEDCONTENTMARKER'
    )
  end
end
