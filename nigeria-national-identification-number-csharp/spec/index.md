# Spec: National Identification Number (NIN) (Nigeria) — C#

- **Package**: `PublicProjects.NigeriaNationalIdentificationNumber`
- **Source**: [`src/PublicProjects.NigeriaNationalIdentificationNumber/NigeriaNationalIdentificationNumber.cs`](../src/PublicProjects.NigeriaNationalIdentificationNumber/NigeriaNationalIdentificationNumber.cs)
- **Status**: implemented
- **Twin**: the Rust crate `nigeria-national-identification-number`, whose spec has the same rules and worked examples
- **Rules source**: Lily Design System `nigeria-national-identification-number` components and validator; [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)

This file is the contract for the package and the source of truth. Where the code, the
XML documentation, the README or the tests disagree with it, this file wins: fix the other file, or
change this spec on purpose and bring the others, and the Rust twin, into line in the same change.

## Identifier

| | |
|---|---|
| Country | Nigeria |
| ISO 3166 code | `NG` |
| Identifier | National Identification Number (NIN) |
| Native name | National Identification Number (NIN) |
| Check digit | none published |

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

Where a person finds it: Shown on the NIN slip and in the NIMC mobile app, and asked for when registering a SIM card, opening a bank account or applying for a passport.

## Format

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

## Normalization

### `NigeriaNationalIdentificationNumber.Compact(string value) : string`

- The identifier with its separators (space, dot, dash, slash) removed; nothing else is touched.
- Total over strings; throws `ArgumentNullException` only for null.
- Idempotent: `Compact(Compact(x)) == Compact(x)`.

| Input | `compact` |
|---|---|
| `12345678901` | `12345678901` |

## Contract

### `NigeriaNationalIdentificationNumber.Validate(string value) : NigeriaNationalIdentificationNumberError?`

- Validates the compact form; therefore validating `x` and validating `compact(x)` agree.
- Rules: Eleven digits. No check-digit algorithm is published.
- The rules are tried in this order and the first broken is returned:

1. `NigeriaNationalIdentificationNumberError.Characters`: a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol.
2. `NigeriaNationalIdentificationNumberError.Length`: too few or too many characters once separators are removed.

- Nothing is repaired: no trimming to length, padding, re-casing or guessing.
- `null` means well formed, not issued.
- For every string, the result is the same as the Rust crate's `validate`
  (`Ok(())` ↔ `null`, `Err(Error::K)` ↔ `NigeriaNationalIdentificationNumberError.K`).

- `NigeriaNationalIdentificationNumber.IsValid(x)` is true exactly when `Validate(x)` is null; it is false for null.
- `NigeriaNationalIdentificationNumber.Parse(x)` throws `NigeriaNationalIdentificationNumberException` with `Error == e` exactly when `Validate(x) == e`; otherwise it holds `Compact(x)`.
- `NigeriaNationalIdentificationNumber.TryParse(x, out id)` returns false exactly when `Parse` would throw.
- `Value` and `ToString()` give the compact form; equality and hashing compare it.
- The constructor is private; `default` holds an empty string and was never validated.

### Error kinds

| Kind | Description | Reachable in this package |
|---|---|---|
| `NigeriaNationalIdentificationNumberError.Characters` | `characters that cannot appear in this identifier` | yes |
| `NigeriaNationalIdentificationNumberError.Length` | `the wrong number of characters` | yes |
| `NigeriaNationalIdentificationNumberError.Checksum` | `the check digit or check letter does not match` | no |
| `NigeriaNationalIdentificationNumberError.Date` | `an embedded date that is not a real calendar date` | no |
| `NigeriaNationalIdentificationNumberError.Structure` | `a structural rule of the scheme is broken` | no |

No error carries any part of the input.

## Worked examples

Each row is asserted by the package's tests, and by the Rust twin's.

| Input | Result |
|---|---|
| `12345678901` | `null` |
| `1234567890` | `NigeriaNationalIdentificationNumberError.Length` |
| `§2345678901` | `NigeriaNationalIdentificationNumberError.Characters` |

## Invariants

- Pure: no I/O, no global state, no locale; the same input always gives the same result.
- Total: no string makes validation fail with anything other than an error kind, including empty
  strings, multi-byte characters at any position and strings of any length.
- No runtime dependencies, no code shared with other packages.
- Errors never echo the input.

## Out of scope

- Whether the identifier was issued, is current, or belongs to a particular person.
- Formatting an identifier for display with separators.
- Other identifiers issued by the same authority with a different shape.

## Change workflow

A change to a rule, a signature or an error condition updates, together and in the same change:

1. this file, and the Rust twin's spec;
2. the code in `src/PublicProjects.NigeriaNationalIdentificationNumber/NigeriaNationalIdentificationNumber.cs`, and the Rust twin's;
3. the XML documentation and the README;
4. the tests, including the worked examples table above.

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` component documentation.
