# ==== nigeria-national-identification-number
def _validate_compact(s: str) -> ErrorKind | None:
    # Format only: eleven digits. No check digit is applied because none is published.
    return _check_digits(s, 11)
# TESTS
def test_covers_worked_cases() -> None:
    expect("1234567890", ErrorKind.LENGTH)
