// ==== nigeria-national-identification-number
static E validate_compact(const char *s, size_t n) {
    // Format only: eleven digits. No check digit is applied because none is published.
    return check_digits(s, n, (const size_t[]){11}, 1);
}
// TESTS
static void test_covers_worked_cases(void) {
    expect("1234567890", E_LENGTH);
}
