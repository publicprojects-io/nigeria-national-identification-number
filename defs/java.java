// ==== nigeria-national-identification-number
private static ErrorKind validateCompact(String s) {
    // Format only: eleven digits. No check digit is applied because none is published.
    return checkDigits(s, 11);
}
// TESTS
@Test
void coversWorkedCases() {
    expect("1234567890", ErrorKind.LENGTH);
}
