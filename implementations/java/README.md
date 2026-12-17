# nigeria-national-identification-number-with-java

Validate the **National Identification Number (NIN)** of **Nigeria** in Java.

- No runtime dependencies.
- One function to check a value, one type to carry a checked value.
- Every error names the rule that failed.
- Rules and worked examples are written down in a [specification](spec/index.md).
- The Java twin of the Rust crate [`nigeria-national-identification-number`](https://github.com/publicprojects-io/nigeria-national-identification-number/tree/main/implementations/rust): same rules, same results.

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

Maven:

```xml
<dependency>
  <groupId>io.publicprojects</groupId>
  <artifactId>nigeria-national-identification-number-with-java</artifactId>
  <version>0.1.1</version>
</dependency>
```

Gradle:

```kotlin
implementation("io.publicprojects:nigeria-national-identification-number-with-java:0.1.1")
```

The package needs Java 17 or later. Its Java package is `io.publicprojects.nigeria_national_identification_number` (the JPMS module has the same name), so it can be used alongside the other identifier packages of this family.

## Quick start

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;

// A well-formed value passes.
NigeriaNationalIdentificationNumber.validate("12345678901"); // Optional.empty
NigeriaNationalIdentificationNumber.isValid("12345678901"); // true

// A malformed value fails with the rule it broke.
NigeriaNationalIdentificationNumber.validate("\u00a72345678901"); // Optional[CHARACTERS]
```

## Tutorial

### 1. Validate what the user typed

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;
import io.publicprojects.nigeria_national_identification_number.ErrorKind;
import io.publicprojects.nigeria_national_identification_number.IdentifierException;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;

String typed = "12345678901";
if (NigeriaNationalIdentificationNumber.validate(typed).isEmpty()) {
    // Accept the value.
}
assertTrue(NigeriaNationalIdentificationNumber.isValid(typed));
```

### 2. Tell the user what is wrong

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;
import io.publicprojects.nigeria_national_identification_number.ErrorKind;
import io.publicprojects.nigeria_national_identification_number.IdentifierException;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;

java.util.function.Function<ErrorKind, String> message = error -> switch (error) {
        case CHARACTERS -> "This number contains characters that are not allowed.";
        case LENGTH -> "This number has the wrong number of characters.";
        case CHECKSUM -> "This number looks mistyped: its check digit does not match.";
        case DATE -> "The date of birth in this number is not a real date.";
        case STRUCTURE -> "This number does not follow the issuing rules.";
};

Optional<ErrorKind> error = NigeriaNationalIdentificationNumber.validate("\u00a72345678901");
assertEquals("This number contains characters that are not allowed.", error.map(message).orElse(""));
```

### 3. Keep the validated value

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;
import io.publicprojects.nigeria_national_identification_number.ErrorKind;
import io.publicprojects.nigeria_national_identification_number.IdentifierException;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;

NigeriaNationalIdentificationNumber id = NigeriaNationalIdentificationNumber.parse("12345678901");
assertEquals("12345678901", id.value());
assertEquals("stored 11 characters", "stored " + id.value().length() + " characters");
```

### 4. Normalize before storing

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;
import io.publicprojects.nigeria_national_identification_number.ErrorKind;
import io.publicprojects.nigeria_national_identification_number.IdentifierException;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;

assertEquals("12345678901", NigeriaNationalIdentificationNumber.compact("12345678901"));
```

### 5. Check many values at once

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;
import io.publicprojects.nigeria_national_identification_number.ErrorKind;
import io.publicprojects.nigeria_national_identification_number.IdentifierException;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;

List<String> inputs = List.of("12345678901", "\u00a72345678901", "");
List<String> accepted = inputs.stream().filter(NigeriaNationalIdentificationNumber::isValid).toList();
assertEquals(List.of("12345678901"), accepted);

long problems = inputs.stream().map(NigeriaNationalIdentificationNumber::validate).filter(Optional::isPresent).count();
assertEquals(2, problems);
```

### 6. Catch an invalid value

```java
import io.publicprojects.nigeria_national_identification_number.NigeriaNationalIdentificationNumber;
import io.publicprojects.nigeria_national_identification_number.ErrorKind;
import io.publicprojects.nigeria_national_identification_number.IdentifierException;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;

IdentifierException thrown = assertThrows(IdentifierException.class, () -> NigeriaNationalIdentificationNumber.parse("\u00a72345678901"));
assertEquals(ErrorKind.CHARACTERS, thrown.kind());
assertTrue(NigeriaNationalIdentificationNumber.tryParse("\u00a72345678901").isEmpty());
```

## Examples

Every row below is a test in this package.

| Input | Result |
|---|---|
| `12345678901` | `Optional.empty()` |
| `1234567890` | `Optional.of(ErrorKind.LENGTH)` |
| `§2345678901` | `Optional.of(ErrorKind.CHARACTERS)` |

## Format

Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit algorithm is published, so only the length and digits can be checked.

## Validation rules

Eleven digits. No check-digit algorithm is published.

The rules run in order, and the first one broken is reported:

| Kind | Meaning for this identifier | Example input |
|---|---|---|
| `ErrorKind.CHARACTERS` | a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol | `§2345678901` |
| `ErrorKind.LENGTH` | too few or too many characters once separators are removed | `1234567890` |

Nothing is repaired: a value is never trimmed, padded, re-cased or guessed. A value that breaks a
rule is reported, so the person who typed it can correct it.

## API

| Item | Purpose |
|---|---|
| `NigeriaNationalIdentificationNumber.validate(String) : Optional<ErrorKind>` | Check a value; on failure, name the rule it broke. |
| `NigeriaNationalIdentificationNumber.isValid(String) : boolean` | Check a value when only yes or no matters. |
| `NigeriaNationalIdentificationNumber.compact(String) : String` | The normalized form that is validated and stored. |
| `NigeriaNationalIdentificationNumber` | A validated value: `parse` (throws), `tryParse` (returns `Optional`), `value`, `toString`, `equals`, `hashCode`, `compareTo`. |
| `ErrorKind` | `CHARACTERS`, `LENGTH`, `CHECKSUM`, `DATE`, `STRUCTURE`; `description()` gives a fixed description. |
| `IdentifierException` | Thrown by `parse`; `kind()` names the rule. Extends `IllegalArgumentException`. |

A null string is a programming error, not invalid data: every method throws `NullPointerException` for it. Full documentation is in the Javadoc.

## Design

- **Specification first.** [spec/index.md](spec/index.md) is the contract. A change to a rule
  changes the spec, the code, the Javadoc and the tests together.
- **Report, never repair.** Invalid input is reported, not corrected.
- **Total.** Validation returns for every string, including empty strings and any Unicode. A
  test feeds it multi-byte characters at every position.
- **Standalone.** No runtime dependencies, and no code shared with the other identifier
  packages in its family: it carries its own copy of every helper it uses.
- **Strict.** Compiled with `-Xlint:all -Werror`; the class is final and immutable.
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
mvn verify        # compile with all lint warnings as errors, then run the tests
mvn javadoc:javadoc
```

## References

- [National Identity Management Commission](https://en.wikipedia.org/wiki/National_Identity_Management_Commission)
- [Specification](spec/index.md)
- Lily Design System `nigeria-national-identification-number-input` and `nigeria-national-identification-number-view` components, whose documented format
  and validator this package follows.

## License

MIT, Apache-2.0, BSD-3-Clause, GPL-2.0-only, GPL-3.0-only, OGL-UK-3.0, CC-BY-SA-4.0; see [LICENSE.md](LICENSE.md).
