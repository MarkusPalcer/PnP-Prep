# requirement: REQ-102
fixture "Child Environment Name Conflicts With A Field" do
    file "09-field-child-field-conflict-failure.tex"
    expect_compilation_failure
    requires_log "Package pnp-blueprint Error: Child environment 'ruestung' conflicts with an"
    requires_log "existing field name."
end
