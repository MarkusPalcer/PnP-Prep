# frozen_string_literal: true

fixture 'Configured Content Minimum' do
  file '67-configured-content-minimum.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'cannot fit at minimum content font size'
  requires_log 'Minimum: 8.0pt'
  requires_log 'Configured minimum'
end
