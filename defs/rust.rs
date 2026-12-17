// ==== nigeria-national-identification-number
// EXAMPLE: "12345678901"
/// Eleven digits. No check-digit algorithm is published.
fn validate_compact(s: &str) -> Result<(), E> {
    // Format only: eleven digits. No check digit is applied because none is published.
    check_digits(s, &[11])
}
// TESTS
#[test]
fn covers_worked_cases() {
    assert_eq!(validate("1234567890"), Err(E::Length));
}
