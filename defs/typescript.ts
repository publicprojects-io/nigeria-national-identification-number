// ==== nigeria-national-identification-number
function validateCompact(s: string): ErrorKind | null {
    // Format only: eleven digits. No check digit is applied because none is published.
    return checkDigits(s, [11]);
}
// TESTS
test("covers worked cases", () => {
    expect(validate("1234567890")).toEqual({ valid: false, error: "Length" });
});
