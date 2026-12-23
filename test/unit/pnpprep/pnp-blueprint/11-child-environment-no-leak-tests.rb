# requirement: REQ-104
fixture "Child Environment Does Not Leak" do
    file "11-child-environment-no-leak.tex"
    manual_test "GLOBAL - Outside before is displayed."
    manual_test "CHILD - Inside is displayed."
    manual_test "GLOBAL - Outside after is displayed."
    manual_test "A child alias may shadow an existing environment inside the parent blueprint."
    manual_test "The original global environment remains available outside the parent blueprint."
    manual_test "The shadowing does not leak outside the parent blueprint instance."
    manual_test "A warning is emitted exactly once."
    manual_test "The warning says child environment 'ruestung' overwrites an existing environment."
end
