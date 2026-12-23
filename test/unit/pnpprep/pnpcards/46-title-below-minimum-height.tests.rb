# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-46

fixture 'Title Below Minimum Height' do
  file '46-title-below-minimum-height.tex'
  build_timeout "1m"
  expect_compilation_failure

  test 'The error identifies the 7 pt minimum and the vertical cause.' do
    expect(log).to include('Title requires less than 7 pt', 'Cause: vertically')
  end
end
