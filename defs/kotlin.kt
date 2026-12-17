// ==== nigeria-national-identification-number
private fun validateCompact(s: String): ErrorKind? {
    // Format only: eleven digits. No check digit is applied because none is published.
    return checkDigits(s, 11)
}
// TESTS
@Test
fun coversWorkedCases() {
    expect("1234567890", ErrorKind.LENGTH)
}
