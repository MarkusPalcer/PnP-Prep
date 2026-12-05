# frozen_string_literal: true

require_relative 'helpers'

fixture 'Title Below Minimum Width With Reference' do
  file '45-title-below-minimum-width-with-reference.tex'
  expect_compilation_failure

  test 'The error identifies the 7 pt minimum and the horizontal cause.' do
    expect(log).to include('Title requires less than 7 pt', 'Cause: horizontally')
  end
end
