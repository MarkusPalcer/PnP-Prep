# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-73

fixture 'Picture Card Page Break' do
  file '72-picture-card-page-break.tex'
  expect_compilation_failure

  requires_log 'Picture card does not allow explicit page breaks'
end
