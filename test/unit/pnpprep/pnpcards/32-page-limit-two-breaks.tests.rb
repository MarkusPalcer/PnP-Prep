# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-32

fixture "Page Limit Two Breaks" do
  file "32-page-limit-two-breaks.tex"
  build_timeout "1m"
  expect_compilation_failure
  requires_log "Package pnpcards Error: Card 2"
  requires_log 'two-page limit'
end
