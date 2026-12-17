---
title: "Identifier: National Identification Number (NIN) (Nigeria)"
identifier: nigeria-national-identification-number
version: 0.1.0
status: accepted
---

# Identifier: National Identification Number (NIN) (Nigeria)

| | |
|---|---|
| Country | Nigeria |
| Country (native) | Nigeria |
| ISO 3166 code | `NG` |
| Identifier | National Identification Number (NIN) |
| Native name | National Identification Number (NIN) |
| Check digit | none published; format rules only |
| Error kinds reported | `Characters`, `Length` |

## Description

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

## Where it is found

Shown on the NIN slip and in the NIMC mobile app, and asked for when registering a SIM card, opening a bank account or applying for a passport.

## Validation is not verification

A value that passes `validate` is well formed. Only the issuing authority can say whether it was
issued, whether it is current, and to whom it belongs.

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` components, whose documented format
  and validator the family follows.
- The reference implementation, the Rust crate [`nigeria-national-identification-number`](https://github.com/publicprojects-io/nigeria-national-identification-number/tree/main/implementations/rust).
