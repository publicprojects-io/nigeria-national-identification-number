# National Identification Number (NIN) (Nigeria)

Validate the **National Identification Number (NIN)** of **Nigeria** across
15 programming languages, backed by a single language-neutral specification.

## At a glance

| | |
|---|---|
| Country | Nigeria, ISO 3166 code `NG` |
| Identifier | National Identification Number (NIN) |
| Native name | National Identification Number (NIN) |
| Example | `12345678901` (compact form `12345678901`) |
| Check digit | none published; format rules only |
| Error kinds reported | `Characters`, `Length` |

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

**Where to find it:** Shown on the NIN slip and in the NIMC mobile app, and asked for when registering a SIM card, opening a bank account or applying for a passport.

## Format and validation rules

**Format:** Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

**Rules:** Eleven digits. No check-digit algorithm is published.

Validation is not verification: a valid value is well formed, not proof that the identifier was
issued or belongs to a particular person.

## Specification

- [Language-neutral specification](../specifications/nigeria-national-identification-number-with-specifications/spec/index.md)
- [Algorithm (pseudocode)](../specifications/nigeria-national-identification-number-with-specifications/spec/algorithm.md)
- [Test vectors (JSON)](../specifications/nigeria-national-identification-number-with-specifications/test-vectors.json)
- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)

## Implementations

Every package is standalone, has zero runtime dependencies, and agrees with the Rust reference
crate on every input:

| Language | Package | Documentation | Package spec |
|---|---|---|---|
| C | [`nigeria-national-identification-number-c`](nigeria-national-identification-number-c/) | [README](nigeria-national-identification-number-c/README.md) | [spec](nigeria-national-identification-number-c/spec/index.md) |
| C++ | [`nigeria-national-identification-number-cpp`](nigeria-national-identification-number-cpp/) | [README](nigeria-national-identification-number-cpp/README.md) | [spec](nigeria-national-identification-number-cpp/spec/index.md) |
| C# | [`nigeria-national-identification-number-csharp`](nigeria-national-identification-number-csharp/) | [README](nigeria-national-identification-number-csharp/README.md) | [spec](nigeria-national-identification-number-csharp/spec/index.md) |
| Elixir | [`nigeria-national-identification-number-elixir`](nigeria-national-identification-number-elixir/) | [README](nigeria-national-identification-number-elixir/README.md) | [spec](nigeria-national-identification-number-elixir/spec/index.md) |
| Go | [`nigeria-national-identification-number-go`](nigeria-national-identification-number-go/) | [README](nigeria-national-identification-number-go/README.md) | [spec](nigeria-national-identification-number-go/spec/index.md) |
| Java | [`nigeria-national-identification-number-java`](nigeria-national-identification-number-java/) | [README](nigeria-national-identification-number-java/README.md) | [spec](nigeria-national-identification-number-java/spec/index.md) |
| JavaScript | [`nigeria-national-identification-number-javascript`](nigeria-national-identification-number-javascript/) | [README](nigeria-national-identification-number-javascript/README.md) | [spec](nigeria-national-identification-number-javascript/spec/index.md) |
| Kotlin | [`nigeria-national-identification-number-kotlin`](nigeria-national-identification-number-kotlin/) | [README](nigeria-national-identification-number-kotlin/README.md) | [spec](nigeria-national-identification-number-kotlin/spec/index.md) |
| PHP | [`nigeria-national-identification-number-php`](nigeria-national-identification-number-php/) | [README](nigeria-national-identification-number-php/README.md) | [spec](nigeria-national-identification-number-php/spec/index.md) |
| Python | [`nigeria-national-identification-number-python`](nigeria-national-identification-number-python/) | [README](nigeria-national-identification-number-python/README.md) | [spec](nigeria-national-identification-number-python/spec/index.md) |
| Ruby | [`nigeria-national-identification-number-ruby`](nigeria-national-identification-number-ruby/) | [README](nigeria-national-identification-number-ruby/README.md) | [spec](nigeria-national-identification-number-ruby/spec/index.md) |
| Rust | [`nigeria-national-identification-number-rust`](nigeria-national-identification-number-rust/) | [README](nigeria-national-identification-number-rust/README.md) | [spec](nigeria-national-identification-number-rust/spec/index.md) |
| Swift | [`nigeria-national-identification-number-swift`](nigeria-national-identification-number-swift/) | [README](nigeria-national-identification-number-swift/README.md) | [spec](nigeria-national-identification-number-swift/spec/index.md) |
| TypeScript | [`nigeria-national-identification-number-typescript`](nigeria-national-identification-number-typescript/) | [README](nigeria-national-identification-number-typescript/README.md) | [spec](nigeria-national-identification-number-typescript/spec/index.md) |
| Zig | [`nigeria-national-identification-number-zig`](nigeria-national-identification-number-zig/) | [README](nigeria-national-identification-number-zig/README.md) | [spec](nigeria-national-identification-number-zig/spec/index.md) |

## Privacy and security

A national identifier is personal data. Validate it at the point of entry, store it only where
needed, and keep it out of logs, URLs, analytics, and error messages. None of these packages log,
store, or transmit input, and their errors carry no part of the rejected value.

## License

MIT, Apache-2.0, BSD-3-Clause, GPL-2.0-only, GPL-3.0-only, OGL-UK-3.0, CC-BY-SA-4.0; see [LICENSE.md](../LICENSE.md).
