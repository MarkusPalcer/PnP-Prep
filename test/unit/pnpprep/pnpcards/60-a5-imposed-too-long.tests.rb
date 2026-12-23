# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-61

fixture 'A5 Imposed Card Too Long' do
  file '60-a5-imposed-too-long.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Card 1'
  requires_log 'exceeds two-page limit'
  requires_log 'Too long for A5'
end
