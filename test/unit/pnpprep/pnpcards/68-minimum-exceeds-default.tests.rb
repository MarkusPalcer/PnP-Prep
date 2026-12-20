# frozen_string_literal: true

fixture 'Minimum Exceeds Default' do
  file '68-minimum-exceeds-default.tex'
  build_timeout "1m"
  expect_compilation_failure
  requires_log 'Minimum content font size exceeds regular size'
end
