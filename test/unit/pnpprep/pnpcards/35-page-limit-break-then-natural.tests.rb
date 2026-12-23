# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-35

fixture "Page Limit Break Then Natural" do
  file "35-page-limit-break-then-natural.tex"
  build_timeout "1m"
  expect_compilation_failure
  requires_log "Package pnpcards Error: Card 1"
  requires_log 'two-page limit'
end
