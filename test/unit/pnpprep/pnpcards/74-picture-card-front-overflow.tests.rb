# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-75

fixture 'Picture Card Front Overflow' do
  file '74-picture-card-front-overflow.tex'
  expect_compilation_failure

  requires_log 'Picture card front cannot fit at minimum content font'
end
