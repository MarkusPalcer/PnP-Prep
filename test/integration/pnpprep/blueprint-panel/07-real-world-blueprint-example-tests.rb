# encoding: utf-8
fixture "Real World Blueprint Example" do
    file "07-real-world-blueprint-example.tex"
    manual_test "Two panels are rendered."
    manual_test "The first panel title is 'Soldat 1'."
    manual_test "The first panel shows 'Schwert1 : AT: 12 PA: 8 TP: 1W+2 INI: 8'."
    manual_test "The first panel shows 'Rüstung1 : RS: 4'."
    manual_test "The second panel title is 'Soldat'."
    manual_test "The second panel shows 'KK: 12'."
    manual_test "The second panel shows 'Schwert : AT: 12 PA: 4 TP: 1W+1 INI: 15'."
    manual_test "Each blueprint instance creates its own panel."
    manual_test "Each panel title contains its blueprint instance name."
    manual_test "Child instances are rendered inside their parent panel."
    manual_test "Child order is preserved."
    manual_test "Child values do not leak between parent instances."
    manual_test "Fields with the same name in different blueprints remain independent."
    manual_test "Optional fields are rendered only when present."
    manual_test "Missing optional values do not cause a compilation error."
end
