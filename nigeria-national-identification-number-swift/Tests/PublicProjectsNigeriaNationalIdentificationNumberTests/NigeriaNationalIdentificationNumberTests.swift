import Foundation
import XCTest
import PublicProjectsNigeriaNationalIdentificationNumber

final class NigeriaNationalIdentificationNumberTests: XCTestCase {
    /// Every worked example in spec/index.md, with its documented result (nil when valid).
    let worked: [(String, ErrorKind?)] = [
        ("12345678901", nil),
        ("1234567890", .length),
        ("§2345678901", .characters),
    ]

    /// Asserts the result of `validate` for one value; nil means valid.
    func expect(_ value: String, _ want: ErrorKind?, file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertEqual(NigeriaNationalIdentificationNumber.validate(value), want, "validate(\(value.debugDescription))", file: file, line: line)
    }

    /// Asserts that two strings have the same UTF-8 bytes (String == would allow canonical
    /// equivalents).
    func sameBytes(_ a: String, _ b: String, file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertEqual(Array(a.utf8), Array(b.utf8), "\(a.debugDescription) != \(b.debugDescription)", file: file, line: line)
    }

    func testExampleIsValidAndEveryConstructorAgrees() throws {
        expect("12345678901", nil)
        XCTAssertTrue(NigeriaNationalIdentificationNumber.isValid("12345678901"))
        let id = try NigeriaNationalIdentificationNumber.parse("12345678901")
        sameBytes(id.value, NigeriaNationalIdentificationNumber.compact("12345678901"))
        sameBytes(id.value, "12345678901")
        sameBytes(id.description, id.value)
        XCTAssertEqual(NigeriaNationalIdentificationNumber("12345678901"), id)
        XCTAssertEqual(NigeriaNationalIdentificationNumber(id.description), id)
        XCTAssertEqual(try NigeriaNationalIdentificationNumber.parse(NigeriaNationalIdentificationNumber.compact("12345678901")), id, "two spellings of one identifier differ")
        XCTAssertEqual(Set([id, try NigeriaNationalIdentificationNumber.parse(NigeriaNationalIdentificationNumber.compact("12345678901"))]).count, 1)
        XCTAssertFalse(id < id)
        let data = try JSONEncoder().encode([id])
        let encoder = JSONEncoder()
        encoder.outputFormatting = .withoutEscapingSlashes
        XCTAssertEqual(String(decoding: try encoder.encode([id]), as: UTF8.self), "[\"12345678901\"]")
        XCTAssertEqual(try JSONDecoder().decode([NigeriaNationalIdentificationNumber].self, from: data), [id])
        XCTAssertThrowsError(try JSONDecoder().decode([NigeriaNationalIdentificationNumber].self, from: Data("[\"§2345678901\"]".utf8)))
    }

    func testWorkedExamples() {
        for (value, want) in worked {
            expect(value, want)
            XCTAssertEqual(NigeriaNationalIdentificationNumber.isValid(value), want == nil, "isValid(\(value.debugDescription)) disagrees with validate")
            XCTAssertEqual(NigeriaNationalIdentificationNumber(value) == nil, want != nil)
            do {
                let id = try NigeriaNationalIdentificationNumber.parse(value)
                XCTAssertNil(want, "parse(\(value.debugDescription)) accepted")
                sameBytes(id.value, NigeriaNationalIdentificationNumber.compact(value))
            } catch {
                XCTAssertEqual(error as? ErrorKind, want, "parse(\(value.debugDescription)) threw \(error)")
            }
        }
    }

    func testCompactIsIdempotent() {
        for (value, want) in worked {
            let once = NigeriaNationalIdentificationNumber.compact(value)
            sameBytes(NigeriaNationalIdentificationNumber.compact(once), once)
            expect(once, want)
        }
    }

    func testValidationIsTotal() {
        let scalars = Array("12345678901".unicodeScalars)
        let replacements: [Unicode.Scalar] = ["é", "€", "𝟘", "\u{0}", "a", "Z", "-", " ", "\u{301}"]
        for i in scalars.indices {
            for r in replacements {
                var copied = scalars
                copied[i] = r
                let value = String(String.UnicodeScalarView(copied))
                _ = NigeriaNationalIdentificationNumber.validate(value)
                _ = NigeriaNationalIdentificationNumber.compact(value)
                _ = NigeriaNationalIdentificationNumber(value)
            }
        }
        for i in 0..<max(scalars.count - 1, 0) {
            for r in ["é", "ß", "Ñ", "𝟘", "e\u{301}", "🇬🇧"] {
                let value = String(String.UnicodeScalarView(scalars[..<i])) + r + String(String.UnicodeScalarView(scalars[(i + 2)...]))
                _ = NigeriaNationalIdentificationNumber.validate(value)
            }
        }
        for n in 0..<40 {
            for c in ["0", "9", "A", "é", "€", "§"] {
                _ = NigeriaNationalIdentificationNumber.validate(String(repeating: c, count: n))
            }
        }
        // Swift strings are always valid Unicode; decoding invalid UTF-8 gives U+FFFD.
        _ = NigeriaNationalIdentificationNumber.validate(String(decoding: [0xFF, 0xFE], as: UTF8.self))
    }

    func testErrorsNameTheRuleAndNeverEchoTheInput() {
        let error = NigeriaNationalIdentificationNumber.validate("§2345678901")
        XCTAssertEqual(error, .characters)
        XCTAssertEqual(error?.description, "characters that cannot appear in this identifier")
        XCTAssertFalse(String(describing: error).contains("§"))
        XCTAssertEqual(ErrorKind.checksum.description, "the check digit or check letter does not match")
        XCTAssertEqual(ErrorKind.allCases.map(\.rawValue), ["Characters", "Length", "Checksum", "Date", "Structure"])
    }

    // Scheme-specific cases, ported from the Rust crate's tests.

    func testCoversWorkedCases() {
        expect("1234567890", .length)
    }
}
