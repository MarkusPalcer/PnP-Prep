# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-13

fixture 'Reference First Line Too Wide' do
  file '13-reference-first-line-too-wide.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Reference does not fit horizontally'
end
