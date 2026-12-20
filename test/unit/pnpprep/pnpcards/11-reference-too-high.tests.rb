# frozen_string_literal: true

require_relative 'helpers'

fixture 'Reference Too High' do
  file '11-reference-too-high.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Reference does not fit vertically'
end
