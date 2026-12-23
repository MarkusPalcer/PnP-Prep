# requirement: REQ-106
fixture "Child Blocks" do
    file "13-child-blocks.tex"
    manual_test "Parent 1 is displayed."
    manual_test "Parent 1 contains Child 1."
    manual_test "Parent 1 contains Child 2."
    manual_test "Parent 1 contains Child 3."
    manual_test "Parent 1 contains Child 4."
    manual_test "Parent 2 is displayed."
    manual_test "Parent 2 contains Child 1."
    manual_test "Parent 2 contains Child 2."
    manual_test "Parent 2 contains Child 3."
    manual_test "Parent 2 contains Child 4."
end
