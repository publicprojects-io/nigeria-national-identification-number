/**
 * Validate the National Identification Number (NIN) of Nigeria (National Identification Number (NIN)).
 *
 * <p>Eleven digits issued by the National Identity Management Commission (NIMC). No check-digit
 * algorithm is published, so only the length and digits can be checked.
 *
 * <p>Eleven digits. No check-digit algorithm is published.
 *
 * <p>The rules are tried in order and the first one broken is reported:
 *
 * <ul>
 *   <li>{@link ErrorKind#CHARACTERS}: a character outside the identifier's alphabet, such as a letter where only digits belong, a lower-case letter, or a symbol.</li>
 *   <li>{@link ErrorKind#LENGTH}: too few or too many characters once separators are removed.</li>
 * </ul>
 *
 * <p>Nothing is repaired: a value is never trimmed to length, padded, re-cased or guessed. A
 * value that passes is well formed; it does not prove that the identifier was issued.
 *
 * <p>This package is the Java twin of the Rust crate {@code nigeria-national-identification-number}: same rules, same error
 * kinds, same worked examples. The contract is in {@code spec/index.md}.
 */
package io.publicprojects.nigeria_national_identification_number;
