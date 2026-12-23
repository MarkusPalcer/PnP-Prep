# requirement: REQ-96
fixture "Child Environments" do
    file "03-child-environment.tex"
    manual_test "Parent 1 is displayed."
    manual_test "Child 1 is displayed."
end
