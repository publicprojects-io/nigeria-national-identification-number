// ==== nigeria-national-identification-number
/// The longest compact form a valid value can have.
const max_compact_length: usize = 11;

fn validateCompact(s: []const u8) ?ErrorKind {
    // Format only: eleven digits. No check digit is applied because none is published.
    return checkDigits(s, &.{11});
}
// TESTS
test "covers_worked_cases" {
    try expect("1234567890", .length);
}
