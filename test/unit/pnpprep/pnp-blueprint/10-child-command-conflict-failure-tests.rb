# requirement: REQ-103
fixture "Child Environment Name Conflicts With A Command" do
    file "10-child-command-conflict-failure.tex"
    expect_compilation_failure
    requires_log "Package pnp-blueprint Error: Child environment 'textbf' conflicts with an"
    requires_log "existing command."
end
