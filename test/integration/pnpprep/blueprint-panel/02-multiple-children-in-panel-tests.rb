fixture "Multiple Children in Panel" do
    file "02-multiple-children-in-panel.tex"
    manual_test "The panel title is 'P'."
    manual_test "The panel shows 'Parent: P'."
    manual_test "The panel shows 'Child A: A'."
    manual_test "The panel shows 'Child B: B'."
    manual_test "All children are rendered inside the panel content area."
    manual_test "Children appear in registration order."
    manual_test "No child content appears outside the panel."
end
