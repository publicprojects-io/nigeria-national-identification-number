// ==== nigeria-national-identification-number
inline std::optional<error_kind> validate_compact(std::string_view s) {
    // Format only: eleven digits. No check digit is applied because none is published.
    return check_digits(s, {11});
}
// TESTS
void test_covers_worked_cases() {
    expect("1234567890", error_kind::length);
}
