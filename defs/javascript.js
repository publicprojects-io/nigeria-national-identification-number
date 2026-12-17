// ==== nigeria-national-identification-number
function validateCompact(s) {
    // Format only: eleven digits. No check digit is applied because none is published.
    return checkDigits(s, [11]);
}
// TESTS
test("covers worked cases", () => {
    assert.deepEqual(validate("1234567890"), { valid: false, error: "Length" });
});
