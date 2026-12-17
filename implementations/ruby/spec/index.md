# Spec: National Identification Number (NIN) (Nigeria) — Ruby

- **Package**: `publicprojects-nigeria-national-identification-number`
- **Source**: [`lib/publicprojects/nigeria_national_identification_number.rb`](../lib/publicprojects/nigeria_national_identification_number.rb)
- **Status**: implemented
- **Twin**: the Rust crate `nigeria-national-identification-number`, whose spec has the same rules and worked examples
- **Rules source**: Lily Design System `nigeria-national-identification-number` components and validator; [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)

This file is the contract for the package and the source of truth. Where the code, the
YARD documentation comments, the README or the tests disagree with it, this file wins: fix the other file, or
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

### `PublicProjects::NigeriaNationalIdentificationNumber.compact(value) -> String`

- The identifier with its separators (space, dot, dash, slash) removed; nothing else is touched.
- Total over strings; raises `TypeError` only for a value that is not a `String`.
- Idempotent: `compact(compact(x)) == compact(x)`.

| Input | `compact` |
|---|---|
| `12345678901` | `12345678901` |

## Contract

### `PublicProjects::NigeriaNationalIdentificationNumber.validate(value) -> Symbol or nil`

- Validates the compact form; therefore validating `x` and validating `compact(x)` agree.
- Rules: Eleven digits. No check-digit algorithm is published.
- The rules are tried in this order and the first broken is returned:

1. `:characters`: a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol.
2. `:length`: too few or too many characters once separators are removed.

- Nothing is repaired: no trimming to length, padding, re-casing or guessing.
- `nil` means well formed, not issued.
- For every string, the result is the same as the Rust crate's `validate`
  (`Ok(())` ↔ `nil`, `Err(Error::Checksum)` ↔ `:checksum`, and likewise for each kind).

- `valid?(x)` is true exactly when `validate(x)` is `nil`.
- `Identifier.parse(x)` (and `Identifier.new(x)`) raises `Error` with `#kind == k` exactly when `validate(x)` is `k`; otherwise it holds `compact(x)`.
- `Identifier.try_parse(x)` is `nil` exactly when `parse` would raise.
- `#value` and `#to_s` give the compact form; `==`, `eql?`, `hash` and `<=>` use it. Instances are frozen.
- A value that is not a `String` raises `TypeError` from every function. A `String` in any encoding, valid or not, never raises.

### Error kinds

| Kind | Description | Reachable in this package |
|---|---|---|
| `:characters` | `characters that cannot appear in this identifier` | yes |
| `:length` | `the wrong number of characters` | yes |
| `:checksum` | `the check digit or check letter does not match` | no |
| `:date` | `an embedded date that is not a real calendar date` | no |
| `:structure` | `a structural rule of the scheme is broken` | no |

No error carries any part of the input.

## Worked examples

Each row is asserted by the package's tests, and by the Rust twin's.

| Input | Result |
|---|---|
| `12345678901` | `nil` |
| `1234567890` | `:length` |
| `§2345678901` | `:characters` |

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
2. the code in `lib/publicprojects/nigeria_national_identification_number.rb`, and the Rust twin's;
3. the YARD documentation comments and the README;
4. the tests, including the worked examples table above.

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` component documentation.
