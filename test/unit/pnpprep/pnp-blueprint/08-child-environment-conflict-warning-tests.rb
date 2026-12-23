# requirement: REQ-101
fixture "Child Environment Conflicts" do
    file "08-child-environment-conflict-warning.tex"
    manual_test "Enemy: Goblin is displayed."
    manual_test "CHILD - Leather is displayed."
    manual_test "A child alias may shadow an existing environment."
    manual_test "The child alias is used inside the parent blueprint."
    manual_test "The original global environment is not used inside the parent blueprint."
    manual_test "A warning is emitted exactly once."
    manual_test "The warning says child environment 'ruestung' overwrites an existing environment."
end
