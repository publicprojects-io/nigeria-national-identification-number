// ==== nigeria-national-identification-number
private static function validateCompact(string $s): ?ErrorKind
{
    // Format only: eleven digits. No check digit is applied because none is published.
    return self::checkDigits($s, [11]);
}
// TESTS
public function testCoversWorkedCases(): void
{
    $this->expect('1234567890', ErrorKind::Length);
}
