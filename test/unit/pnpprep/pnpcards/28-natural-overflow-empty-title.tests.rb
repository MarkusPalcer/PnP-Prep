# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-28

fixture 'Natural Overflow Empty Title' do
  file '28-page-limit-natural-empty-title.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Card 3'
  requires_log 'two-page limit'
end
