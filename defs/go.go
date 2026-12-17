// ==== nigeria-national-identification-number
func validateCompact(s string) ErrorKind {
	// Format only: eleven digits. No check digit is applied because none is published.
	return checkDigits(s, 11)
}
// TESTS
func TestCoversWorkedCases(t *testing.T) {
	expect(t, "1234567890", Length)
}
