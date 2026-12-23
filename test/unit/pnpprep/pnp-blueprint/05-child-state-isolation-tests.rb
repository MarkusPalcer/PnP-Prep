# requirement: REQ-98
fixture "Child State Isolation" do
    file "05-child-state-isolation.tex"
    manual_test "The first parent is displayed as P1."
    manual_test "The first child is displayed as C1."
    manual_test "The second parent is displayed as P2."
    manual_test "The second child is displayed as C2."
end
