# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-36

fixture "Page Limit Natural Then Trailing Break" do
  file "36-page-limit-natural-then-trailing-break.tex"
  build_timeout "1m"
  expect_compilation_failure
  requires_log "Package pnpcards Error: Card 2"
  requires_log 'two-page limit'
end
