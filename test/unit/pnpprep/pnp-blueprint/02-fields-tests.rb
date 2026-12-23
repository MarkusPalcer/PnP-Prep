# requirement: REQ-95
fixture "Fields" do
    file "02-fields.tex"
    manual_test "Name: Alice is displayed."
    manual_test "Age: 42 is displayed for Alice."
    manual_test "Name: Bob is displayed."
end
