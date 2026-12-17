# PublicProjects.NigeriaNationalIdentificationNumber

Validate the **National Identification Number (NIN)** of **Nigeria** in C#.

- No runtime dependencies.
- One function to check a value, one type to carry a checked value.
- Every error names the rule that failed.
- Rules and worked examples are written down in a [specification](spec/index.md).
- The C# twin of the Rust crate [`nigeria-national-identification-number`](https://github.com/publicprojects-io/nigeria-national-identification-number/tree/main/implementations/rust): same rules, same results.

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
dotnet add package PublicProjects.NigeriaNationalIdentificationNumber
```

The package targets .NET 8 or later. Everything is in the `PublicProjects` namespace, under names unique to this identifier, so it can be used alongside the other identifier packages of this family.

## Quick start

```csharp
using PublicProjects;

// A well-formed value passes.
NigeriaNationalIdentificationNumber.Validate("12345678901"); // null
NigeriaNationalIdentificationNumber.IsValid("12345678901"); // true

// A malformed value fails with the rule it broke.
NigeriaNationalIdentificationNumber.Validate("\u00a72345678901"); // NigeriaNationalIdentificationNumberError.Characters
```

## Tutorial

### 1. Validate what the user typed

```csharp
using PublicProjects;
using Xunit;

var typed = "12345678901";
if (NigeriaNationalIdentificationNumber.Validate(typed) is null)
{
    // Accept the value.
}
Assert.True(NigeriaNationalIdentificationNumber.IsValid(typed));
```

### 2. Tell the user what is wrong

```csharp
using PublicProjects;
using Xunit;

static string Message(NigeriaNationalIdentificationNumberError error) => error switch
{
        NigeriaNationalIdentificationNumberError.Characters => "This number contains characters that are not allowed.",
        NigeriaNationalIdentificationNumberError.Length => "This number has the wrong number of characters.",
        NigeriaNationalIdentificationNumberError.Checksum => "This number looks mistyped: its check digit does not match.",
        NigeriaNationalIdentificationNumberError.Date => "The date of birth in this number is not a real date.",
        NigeriaNationalIdentificationNumberError.Structure => "This number does not follow the issuing rules.",
    _ => "This number is not valid.",
};

var error = NigeriaNationalIdentificationNumber.Validate("\u00a72345678901");
Assert.Equal("This number contains characters that are not allowed.", error is { } e ? Message(e) : "");
```

### 3. Keep the validated value

```csharp
using PublicProjects;
using Xunit;

static string Record(NigeriaNationalIdentificationNumber id) => $"stored {id.Value.Length} characters";

var id = NigeriaNationalIdentificationNumber.Parse("12345678901");
Assert.Equal("12345678901", id.Value);
Assert.Equal("stored 11 characters", Record(id));
```

### 4. Normalize before storing

```csharp
using PublicProjects;
using Xunit;

Assert.Equal("12345678901", NigeriaNationalIdentificationNumber.Compact("12345678901"));
```

### 5. Check many values at once

```csharp
using PublicProjects;
using Xunit;

string[] inputs = ["12345678901", "\u00a72345678901", ""];
var accepted = inputs.Where(NigeriaNationalIdentificationNumber.IsValid).ToArray();
Assert.Equal(new[] { "12345678901" }, accepted);

var problems = inputs.Select(NigeriaNationalIdentificationNumber.Validate).Where(error => error is not null).ToArray();
Assert.Equal(2, problems.Length);
```

### 6. Catch an invalid value

```csharp
using PublicProjects;
using Xunit;

var thrown = Assert.Throws<NigeriaNationalIdentificationNumberException>(() => NigeriaNationalIdentificationNumber.Parse("\u00a72345678901"));
Assert.Equal(NigeriaNationalIdentificationNumberError.Characters, thrown.Error);
Assert.False(NigeriaNationalIdentificationNumber.TryParse("\u00a72345678901", out _));
```

## Examples

Every row below is a test in this package.

| Input | Result |
|---|---|
| `12345678901` | `null` |
| `1234567890` | `NigeriaNationalIdentificationNumberError.Length` |
| `§2345678901` | `NigeriaNationalIdentificationNumberError.Characters` |

## Format

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

## Validation rules

Eleven digits. No check-digit algorithm is published.

The rules run in order, and the first one broken is reported:

| Kind | Meaning for this identifier | Example input |
|---|---|---|
| `NigeriaNationalIdentificationNumberError.Characters` | a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol | `§2345678901` |
| `NigeriaNationalIdentificationNumberError.Length` | too few or too many characters once separators are removed | `1234567890` |

Nothing is repaired: a value is never trimmed, padded, re-cased or guessed. A value that breaks a
rule is reported, so the person who typed it can correct it.

## API

| Item | Purpose |
|---|---|
| `NigeriaNationalIdentificationNumber.Validate(string) : NigeriaNationalIdentificationNumberError?` | Check a value; on failure, name the rule it broke. |
| `NigeriaNationalIdentificationNumber.IsValid(string?) : bool` | Check a value when only yes or no matters. |
| `NigeriaNationalIdentificationNumber.Compact(string) : string` | The normalized form that is validated and stored. |
| `NigeriaNationalIdentificationNumber` | A validated value: `Parse` (throws), `TryParse`, `Value`, `ToString`, equality; implements `IParsable`. |
| `NigeriaNationalIdentificationNumberError` | `Characters`, `Length`, `Checksum`, `Date`, `Structure`. |
| `NigeriaNationalIdentificationNumber.Describe(NigeriaNationalIdentificationNumberError) : string` | A fixed description of each error kind. |
| `NigeriaNationalIdentificationNumberException` | Thrown by `Parse`; `Error` names the rule. Extends `FormatException`. |

A null string is a programming error, not invalid data: `Validate`, `Compact` and `Parse` throw `ArgumentNullException`, while `IsValid` and `TryParse` return false. Full documentation is in the XML documentation comments.

## Design

- **Specification first.** [spec/index.md](spec/index.md) is the contract. A change to a rule
  changes the spec, the code, the XML documentation and the tests together.
- **Report, never repair.** Invalid input is reported, not corrected.
- **Total.** Validation returns for every string, including empty strings and any Unicode. A
  test feeds it multi-byte characters at every position.
- **Standalone.** No runtime dependencies, and no code shared with the other identifier
  packages in its family: it carries its own copy of every helper it uses.
- **Strict.** Nullable reference types, warnings as errors, and the recommended .NET analyzers; trimming- and AOT-compatible.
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
dotnet test     # unit tests, worked examples and the README examples
dotnet pack -c Release
```

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- [Specification](spec/index.md)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` components, whose documented format
  and validator this package follows.

## License

MIT, Apache-2.0, BSD-3-Clause, GPL-2.0-only, GPL-3.0-only, OGL-UK-3.0, CC-BY-SA-4.0; see [LICENSE.md](LICENSE.md).
