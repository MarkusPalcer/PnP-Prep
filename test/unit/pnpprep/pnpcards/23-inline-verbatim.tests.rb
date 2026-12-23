# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-23

fixture 'Inline Verbatim' do
  file '23-inline-verbatim.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log '\\verb illegal in argument'
end
