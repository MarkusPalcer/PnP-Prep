# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-29

fixture 'Natural Overflow Formatted Title' do
  file '29-page-limit-natural-formatted-title.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Card 2'
  requires_log 'two-page limit'
  test 'The title is reported without executing its macro for the failed card.' do
    expect(log[/! Package pnpcards Error:.*?(?=\n\s*\n)/m]).to include('\\TitleEffect')
    expect(log.scan('TITLE-EXECUTED').size).to eq(0)
  end
end
