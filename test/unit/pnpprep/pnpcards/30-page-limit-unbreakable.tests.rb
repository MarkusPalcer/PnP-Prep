# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-30

fixture 'Page Limit Unbreakable' do
  file '30-page-limit-unbreakable.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Card 1'
  requires_log 'two-page limit'
end
