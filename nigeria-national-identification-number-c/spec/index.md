# Spec: National Identification Number (NIN) (Nigeria) — C

- **Package**: `nigeria-national-identification-number-with-c`
- **Source**: [`src/nigeria_national_identification_number.c`](../src/nigeria_national_identification_number.c)
- **Status**: implemented
- **Twin**: the Rust crate `nigeria-national-identification-number`, whose spec has the same rules and worked examples
- **Rules source**: Lily Design System `nigeria-national-identification-number` components and validator; [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)

This file is the contract for the package and the source of truth. Where the code, the
Doxygen comments, the README or the tests disagree with it, this file wins: fix the other file, or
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

### `size_t nigeria_national_identification_number_compact(const char *value, char *out, size_t out_size)`

- The identifier with its separators (space, dot, dash, slash) removed; nothing else is touched.
- Total over strings; `NULL` compacts to the empty string; returns the full length and writes at most `out_size` bytes, NUL included.
- Idempotent: `compact(compact(x)) == compact(x)`.

| Input | `compact` |
|---|---|
| `12345678901` | `12345678901` |

## Contract

### `nigeria_national_identification_number_result nigeria_national_identification_number_validate(const char *value)`

- Validates the compact form; therefore validating `x` and validating `compact(x)` agree.
- Rules: Eleven digits. No check-digit algorithm is published.
- The rules are tried in this order and the first broken is returned:

1. `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_CHARACTERS`: a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol.
2. `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_LENGTH`: too few or too many characters once separators are removed.

- Nothing is repaired: no trimming to length, padding, re-casing or guessing.
- `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_OK` means well formed, not issued.
- For every string, the result is the same as the Rust crate's `validate`
  (`Ok(())` ↔ `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_OK`, `Err(Error::K)` ↔ `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_K`).

- `nigeria_national_identification_number_validate` returns `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_OK` (zero) or exactly one of the five error kinds; `NULL` gives `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_CHARACTERS`.
- `nigeria_national_identification_number_is_valid(x)` is true exactly when `nigeria_national_identification_number_validate(x)` is `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_OK`.
- `nigeria_national_identification_number_compact(x, out, size)` returns the length of the compact form and, when `out` is not `NULL` and `size` is not zero, writes as much of it as fits followed by a NUL (as `snprintf` does); `out` may be `NULL` (then nothing is written).
- `nigeria_national_identification_number_parse(x, &v)` returns what `nigeria_national_identification_number_validate(x)` returns; on `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_OK`, `v.compact` holds the compact form, otherwise the empty string.
- `nigeria_national_identification_number_describe(k)` returns the fixed description of `k`, the same text as the Rust crate's `Display`.

### Error kinds

| Kind | Description | Reachable in this package |
|---|---|---|
| `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_CHARACTERS` | `characters that cannot appear in this identifier` | yes |
| `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_LENGTH` | `the wrong number of characters` | yes |
| `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_CHECKSUM` | `the check digit or check letter does not match` | no |
| `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_DATE` | `an embedded date that is not a real calendar date` | no |
| `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_STRUCTURE` | `a structural rule of the scheme is broken` | no |

No error carries any part of the input.

## Worked examples

Each row is asserted by the package's tests, and by the Rust twin's.

| Input | Result |
|---|---|
| `12345678901` | `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_OK` |
| `1234567890` | `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_LENGTH` |
| `§2345678901` | `NIGERIA_NATIONAL_IDENTIFICATION_NUMBER_CHARACTERS` |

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
2. the code in `src/nigeria_national_identification_number.c`, and the Rust twin's;
3. the Doxygen comments and the README;
4. the tests, including the worked examples table above.

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` component documentation.
