# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-40

fixture 'Page Limit Back One Sp Too High' do
  file '40-page-limit-back-one-sp-too-high.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Card 1'
  requires_log 'two-page limit'
end
