// ==== nigeria-national-identification-number
private func validateCompact(_ s: [UInt8]) -> ErrorKind? {
    // Format only: eleven digits. No check digit is applied because none is published.
    checkDigits(s, 11)
}
// TESTS
func testCoversWorkedCases() {
    expect("1234567890", .length)
}
