# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-43

fixture 'Title Below Minimum With Reference Only' do
  file '43-title-below-minimum-reference-only.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Card 2'

  test 'The error identifies the 7 pt minimum and the horizontal cause.' do
    expect(log).to include('Title requires less than 7 pt', 'Cause: horizontally')
  end
end
