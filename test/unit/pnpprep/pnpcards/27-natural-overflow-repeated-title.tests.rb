# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-27

fixture 'Natural Overflow Repeated Title' do
  file '27-page-limit-natural-repeated-title.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Card 3'
  requires_log 'two-page limit'
  test 'The error identifies the repeated title.' do
    expect(log[/! Package pnpcards Error:.*?(?=\n\s*\n)/m]).to include('Repeated title')
  end
end
