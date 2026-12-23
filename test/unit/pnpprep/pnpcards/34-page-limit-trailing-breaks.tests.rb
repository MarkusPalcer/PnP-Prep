# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-34

fixture "Page Limit Trailing Breaks" do
  file "34-page-limit-trailing-breaks.tex"
  build_timeout "1m"
  expect_compilation_failure
  requires_log "Package pnpcards Error: Card 1"
  requires_log 'two-page limit'
end
