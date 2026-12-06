fixture "Children in Panel" do
    file "01-children-in-panel.tex"
    manual_test "The panel title is 'P'."
    manual_test "The panel shows 'Parent: P'."
    manual_test "The panel shows 'Child: C'."
    manual_test "The child content appears inside the panel content area."
    manual_test "The child is not rendered outside the panel."
end
