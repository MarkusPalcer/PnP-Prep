# frozen_string_literal: true

require_relative 'helpers'

fixture 'Inline Verbatim' do
  file '23-inline-verbatim.tex'
  expect_compilation_failure
  requires_log '\\verb illegal in argument'
end
