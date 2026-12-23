# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-10

fixture 'Reference Too Wide' do
  file '10-reference-too-wide.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Reference does not fit horizontally'
end
