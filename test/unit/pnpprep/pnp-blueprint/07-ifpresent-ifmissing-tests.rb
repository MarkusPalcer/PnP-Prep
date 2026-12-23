# requirement: REQ-100
fixture "IfPresent and IfMissing" do
    file "07-ifpresent-ifmissing.tex"
    manual_test "Object A is displayed."
    manual_test "Object A shows 'Present: VALUE'."
    manual_test "Object B is displayed."
    manual_test "Object B shows 'Missing: DEFAULT'."
    manual_test "\\ifpresent only renders content for existing fields."
    manual_test "\\ifmissing only renders content for missing fields."
    manual_test "Missing optional fields do not cause an error."
end
