# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-33

fixture "Page Limit Consecutive Breaks" do
  file "33-page-limit-consecutive-breaks.tex"
  build_timeout "1m"
  expect_compilation_failure
  requires_log "Package pnpcards Error: Card 1"
  requires_log 'two-page limit'
end
