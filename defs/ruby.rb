# ==== nigeria-national-identification-number
def validate_compact(s)
  # Format only: eleven digits. No check digit is applied because none is published.
  check_digits(s, 11)
end
# TESTS
def test_covers_worked_cases
  assert_kind "1234567890", :length
end
