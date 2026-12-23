# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-50

fixture 'Title Just Below 7 pt' do
  file '49-title-just-below-7-pt.tex'
  build_timeout "1m"
  expect_compilation_failure

  test 'A just-under-7-pt title reports the horizontal minimum.' do
    expect(log).to include('Title requires less than 7 pt', 'Cause: horizontally')
  end
end
