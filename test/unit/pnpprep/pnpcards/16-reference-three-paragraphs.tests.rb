# frozen_string_literal: true

require_relative 'helpers'

fixture 'Reference Three Paragraphs' do
  file '16-reference-three-paragraphs.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Package pnpcards Error: Reference exceeds two lines'
end
