# ==== nigeria-national-identification-number
defp validate_compact(s) do
  # Format only: eleven digits. No check digit is applied because none is published.
  check_digits(s, [11])
end
# TESTS
test "covers worked cases" do
  expect("1234567890", :length)
end
