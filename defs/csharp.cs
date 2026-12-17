// ==== nigeria-national-identification-number
private static E? ValidateCompact(string s)
{
    // Format only: eleven digits. No check digit is applied because none is published.
    return CheckDigits(s, 11);
}
// TESTS
/// <summary>Covers worked cases.</summary>
[Fact]
public void CoversWorkedCases()
{
    Assert.Equal(E.Length, Id.Validate("1234567890"));
}
