# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-45

fixture 'Title Below Minimum Width With Reference' do
  file '45-title-below-minimum-width-with-reference.tex'
  build_timeout "1m"
  expect_compilation_failure

  test 'The error identifies the 7 pt minimum and the horizontal cause.' do
    expect(log).to include('Title requires less than 7 pt', 'Cause: horizontally')
  end
end
