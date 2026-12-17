# nigeria-national-identification-number-with-ruby

Validate the **National Identification Number (NIN)** of **Nigeria** in Ruby.

- No runtime dependencies.
- One function to check a value, one type to carry a checked value.
- Every error names the rule that failed.
- Rules and worked examples are written down in a [specification](spec/index.md).
- The Ruby twin of the Rust crate [`nigeria-national-identification-number`](https://github.com/publicprojects-io/nigeria-national-identification-number/tree/main/implementations/rust): same rules, same results.

## Introduction

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

**Where to find it:** Shown on the NIN slip and in the NIMC mobile app, and asked for when registering a SIM card, opening a bank account or applying for a passport.

| | |
|---|---|
| Country | Nigeria, ISO 3166 code `NG` |
| Identifier | National Identification Number (NIN) |
| Native name | National Identification Number (NIN) |
| Check digit | none published; format rules only |

People mistype identifiers. A check digit, where the scheme has one, catches most single-digit
mistakes and swapped neighbours; format and date rules catch much of the rest. Validating at
the point of entry turns a silent data-quality problem into an immediate, specific message.

Validation is not verification. A valid value is well formed; only the issuing authority can say
whether it was issued, and to whom.

## Installation

```sh
gem install publicprojects-nigeria-national-identification-number
```

Or in a Gemfile:

```ruby
gem "publicprojects-nigeria-national-identification-number"
```

The gem needs Ruby 3.0 or later and has no dependencies. Load it with `require "publicprojects/nigeria_national_identification_number"`; everything lives in the module `PublicProjects::NigeriaNationalIdentificationNumber`, so gems of this family can be loaded together.

## Quick start

```ruby
require "publicprojects/nigeria_national_identification_number"

# A well-formed value passes.
PublicProjects::NigeriaNationalIdentificationNumber.validate("12345678901") # => nil
PublicProjects::NigeriaNationalIdentificationNumber.valid?("12345678901") # => true

# A malformed value fails with the rule it broke.
PublicProjects::NigeriaNationalIdentificationNumber.validate("§2345678901") # => :characters
```

## Tutorial

### 1. Validate what the user typed

```ruby
require "publicprojects/nigeria_national_identification_number"

typed = "12345678901"
PublicProjects::NigeriaNationalIdentificationNumber.validate(typed) # => nil
PublicProjects::NigeriaNationalIdentificationNumber.valid?(typed) # => true
```

### 2. Tell the user what is wrong

```ruby
require "publicprojects/nigeria_national_identification_number"

messages = {
  characters: "This number contains characters that are not allowed.",
  length: "This number has the wrong number of characters.",
  checksum: "This number looks mistyped: its check digit does not match.",
  date: "The date of birth in this number is not a real date.",
  structure: "This number does not follow the issuing rules."
}

error = PublicProjects::NigeriaNationalIdentificationNumber.validate("§2345678901")
error # => :characters
messages.fetch(error) # => "This number contains characters that are not allowed."
```

### 3. Keep the validated value

```ruby
require "publicprojects/nigeria_national_identification_number"

number = PublicProjects::NigeriaNationalIdentificationNumber::Identifier.parse("12345678901")
number.value # => "12345678901"
number.to_s # => "12345678901"
"stored #{number.value.length} characters" # => "stored 11 characters"
```

### 4. Normalize before storing

```ruby
require "publicprojects/nigeria_national_identification_number"

PublicProjects::NigeriaNationalIdentificationNumber.compact("12345678901") # => "12345678901"
```

### 5. Check many values at once

```ruby
require "publicprojects/nigeria_national_identification_number"

inputs = ["12345678901", "§2345678901", ""]
inputs.select { |value| PublicProjects::NigeriaNationalIdentificationNumber.valid?(value) } # => ["12345678901"]
inputs.count { |value| PublicProjects::NigeriaNationalIdentificationNumber.validate(value) } # => 2
```

### 6. Catch an invalid value

```ruby
require "publicprojects/nigeria_national_identification_number"

error =
  begin
    PublicProjects::NigeriaNationalIdentificationNumber::Identifier.parse("§2345678901")
  rescue PublicProjects::NigeriaNationalIdentificationNumber::Error => e
    e
  end
error.kind # => :characters
error.message # => "characters that cannot appear in this identifier"
PublicProjects::NigeriaNationalIdentificationNumber.describe(:characters) # => "characters that cannot appear in this identifier"

PublicProjects::NigeriaNationalIdentificationNumber::Identifier.try_parse("§2345678901") # => nil
```

## Examples

Every row below is a test in this package.

| Input | Result |
|---|---|
| `12345678901` | `nil` |
| `1234567890` | `:length` |
| `§2345678901` | `:characters` |

## Format

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

## Validation rules

Eleven digits. No check-digit algorithm is published.

The rules run in order, and the first one broken is reported:

| Kind | Meaning for this identifier | Example input |
|---|---|---|
| `:characters` | a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol | `§2345678901` |
| `:length` | too few or too many characters once separators are removed | `1234567890` |

Nothing is repaired: a value is never trimmed, padded, re-cased or guessed. A value that breaks a
rule is reported, so the person who typed it can correct it.

## API

| Item | Purpose |
|---|---|
| `PublicProjects::NigeriaNationalIdentificationNumber.validate(value) -> Symbol or nil` | Check a value; on failure, name the rule it broke. |
| `PublicProjects::NigeriaNationalIdentificationNumber.valid?(value) -> true or false` | Check a value when only yes or no matters. |
| `PublicProjects::NigeriaNationalIdentificationNumber.compact(value) -> String` | The normalized form that is validated and stored. |
| `PublicProjects::NigeriaNationalIdentificationNumber.describe(kind) -> String` | A fixed description of an error kind. |
| `PublicProjects::NigeriaNationalIdentificationNumber::Identifier` | A validated, frozen value: `.parse(value)` or `.new(value)` (raise `Error`), `.try_parse(value)` (returns `nil`), `#value`, `#to_s`; `==`, `eql?`, `hash` and `<=>` use the compact form. |
| `PublicProjects::NigeriaNationalIdentificationNumber::Error` | Raised by `parse`; `#kind` names the rule (`:characters`, `:length`, `:checksum`, `:date`, `:structure`). Subclass of `ArgumentError`. |
| `PublicProjects::NigeriaNationalIdentificationNumber::KINDS` | The five error kinds, in order. |

A value that is not a `String` is a programming error, not invalid data: every function raises `TypeError` for it. Input is read as UTF-8: a string in another encoding is converted, and invalid bytes never raise (they are reported as `:characters` like any other character outside the scheme). Full documentation is in the YARD comments (`yard doc`).

## Design

- **Specification first.** [spec/index.md](spec/index.md) is the contract. A change to a rule
  changes the spec, the code, the YARD documentation comments and the tests together.
- **Report, never repair.** Invalid input is reported, not corrected.
- **Total.** Validation returns for every string, including empty strings and any Unicode. A
  test feeds it multi-byte characters at every position.
- **Standalone.** No runtime dependencies, and no code shared with the other identifier
  packages in its family: it carries its own copy of every helper it uses.
- **Strict.** Warning-free under `ruby -w`; frozen string literals; ASCII-only character tests (explicit ranges such as `[0-9]`, never `[[:digit:]]`, which accepts other scripts), as the Rust crate's byte tests.
- **Same as Rust.** Results match the Rust crate `nigeria-national-identification-number` for every input.

## Privacy and security

A national identifier is personal data, and in many countries a sensitive one. Validate it where
it is entered; store it only where it is needed; keep it out of logs, URLs, analytics and error
messages. This package never logs, stores or transmits anything, and its errors carry no part
of the input.

## Limitations

- A valid value is well formed, not necessarily issued, current or belonging to the person who
  presents it. Only the issuing authority can confirm that.
- Only published rules are applied. This scheme publishes no check-digit algorithm, so format rules are all that can be checked.
- Rules follow the scheme as documented in the references below; issuing practice can change.

## Development

```sh
rake test               # unit tests, worked examples and the README examples
ruby -wc lib/**/*.rb     # syntax and warnings
gem build *.gemspec
```

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- [Specification](spec/index.md)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` components, whose documented format
  and validator this package follows.

## License

MIT, Apache-2.0, BSD-3-Clause, GPL-2.0-only, GPL-3.0-only, OGL-UK-3.0, CC-BY-SA-4.0; see [LICENSE.md](LICENSE.md).
