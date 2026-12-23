# frozen_string_literal: true

require_relative 'helpers'
# requirement: REQ-37

fixture "Page Limit Natural Then Break" do
  file "37-page-limit-natural-then-break.tex"
  build_timeout "1m"
  expect_compilation_failure
  requires_log "Package pnpcards Error: Card 1"
  requires_log 'two-page limit'
end
