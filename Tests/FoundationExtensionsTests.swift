import XCTest
@testable import ZenFoundation

final class FoundationExtensionsTests: XCTestCase {
	
	// MARK: - NSAttributedString
	
	func testAttributedStringOperators() {
		var text = NSAttributedString(string: "Hello")
		text += NSAttributedString(string: ",")
		text += " world"
		XCTAssertEqual(text.string, "Hello, world")
		XCTAssertEqual((NSAttributedString(string: "a") + NSAttributedString(string: "b")).string, "ab")
		XCTAssertEqual((NSAttributedString(string: "a") + "c").string, "ac")
	}
	
	// MARK: - CharacterSet / Locale
	
	func testCharacterSet() {
		XCTAssertEqual(CharacterSet(charactersIn: "cab").characters, ["a", "b", "c"])
		XCTAssertEqual(CharacterSet(charactersIn: "AB").codePoints, [65, 66])
		XCTAssertEqual(CharacterSet(charactersIn: "a😀").codePoints, [97, 0x1F600])
		XCTAssertEqual(CharacterSet(charactersIn: "😀").characters, ["😀"])
	}
	
	func testLocaleAlphabet() throws {
		let alphabet = try XCTUnwrap(Locale(identifier: "en").alphabet)
		XCTAssertEqual(Array(alphabet.prefix(3)), ["A", "B", "C"])
		XCTAssertTrue(alphabet.contains("z"))
	}
	
	// MARK: - Decimal
	
	func testDecimal() throws {
		XCTAssertEqual(try XCTUnwrap(Decimal(string: "1.25")).doubleValue, 1.25)
		XCTAssertEqual(try XCTUnwrap(Decimal(string: "-1.75")).intValue, -1)
		XCTAssertEqual(try XCTUnwrap(Decimal(string: "1.50")).stringValue, "1.5")
		XCTAssertTrue(try XCTUnwrap(Decimal(string: "-0.1")).isNegative)
		XCTAssertFalse(Decimal(0).isNegative)
		XCTAssertTrue(Decimal(0).isZero)
		XCTAssertEqual(try XCTUnwrap(Decimal(string: "2.345")).rounded(2), try XCTUnwrap(Decimal(string: "2.35")))
		XCTAssertEqual(try XCTUnwrap(Decimal(string: "2.345")).rounded(2, mode: .down), try XCTUnwrap(Decimal(string: "2.34")))
		XCTAssertEqual(Decimal(1234).rounded(-2), Decimal(1200))
	}
	
	// MARK: - DateFormatter
	
	func testDateFormatterTemplate() {
		let formatter = DateFormatter(
			template: "MMMMd",
			locale: Locale(identifier: "en_US"),
			timeZone: TimeZone(identifier: "UTC") ?? .gmt
		)
		XCTAssertEqual(formatter.dateFormat, "MMMM d")
		XCTAssertEqual(formatter.timeZone, TimeZone(identifier: "UTC"))
	}
	
	func testDateFormatterTemplateUsesLocale() throws {
		// The locale was used only to generate the format: the names of months came from the current locale.
		let utc = try XCTUnwrap(TimeZone(identifier: "UTC"))
		let date = Date(timeIntervalSince1970: 1_797_552_000) // 18 December 2026, UTC
		let russian = DateFormatter(template: "MMMMd", locale: Locale(identifier: "ru_RU"), timeZone: utc)
		let english = DateFormatter(template: "MMMMd", locale: Locale(identifier: "en_US"), timeZone: utc)
		XCTAssertEqual(russian.locale, Locale(identifier: "ru_RU"))
		XCTAssertEqual(russian.string(from: date), "18 декабря")
		XCTAssertEqual(english.string(from: date), "December 18")
	}
	
	// MARK: - OperationQueue
	
	func testRunningOperations() {
		let queue = OperationQueue()
		let started = expectation(description: "started")
		let release = DispatchSemaphore(value: 0)
		let operation = BlockOperation {
			started.fulfill()
			release.wait()
		}
		queue.addOperation(operation)
		wait(for: [started], timeout: 5)
		XCTAssertEqual(queue.runningOperations, [operation])
		release.signal()
		queue.waitUntilAllOperationsAreFinished()
		XCTAssertTrue(queue.runningOperations.isEmpty)
	}
	
	// MARK: - Scanner
	
	func testScanner() {
		let scanner = Scanner(string: "3.5 kg 42 FF key=value")
		XCTAssertEqual(scanner.scanDouble, 3.5)
		XCTAssertEqual(scanner.scan(string: "kg"), "kg")
		XCTAssertEqual(scanner.scanInt, 42)
		XCTAssertEqual(scanner.scanHexInt32, 255)
		XCTAssertEqual(scanner.scanUp(to: "="), "key")
		XCTAssertNil(scanner.scanInt)
		XCTAssertEqual(Scanner(string: "1FFFFFFFF").scanHexInt32, UInt32.max)
		XCTAssertEqual(Scanner(string: "1FFFFFFFF").scanHexInt64, 0x1FFFFFFFF)
		XCTAssertEqual(Scanner(string: "-7").scanInt64, -7)
		XCTAssertEqual(Scanner(string: "12.5").scanDecimal, Decimal(string: "12.5"))
	}
	
	// MARK: - UserDefaults
	
	func testUserDefaultsSubscripts() throws {
		enum Theme: String {
			case light
			case dark
		}
		let suiteName = "ZenFoundationTests." + UUID().uuidString
		let defaults = try XCTUnwrap(UserDefaults(suiteName: suiteName))
		defer {
			defaults.removePersistentDomain(forName: suiteName)
		}
		defaults["launchCount"] = 5
		let launchCount: Int? = defaults["launchCount"]
		XCTAssertEqual(launchCount, 5)
		defaults["theme"] = Theme.dark
		let theme: Theme? = defaults["theme"]
		XCTAssertEqual(theme, .dark)
		defaults["launchCount"] = Int?.none
		let removed: Int? = defaults["launchCount"]
		XCTAssertNil(removed)
	}
	
	// MARK: - String
	
	func testStringError() {
		XCTAssertThrowsError(try { throw "The file is corrupted" }()) { error in
			XCTAssertEqual(error.localizedDescription, "The file is corrupted")
		}
	}
	
	func testDocumentDirectoryPath() {
		let path = "notes.txt".includingDocumentDirectoryPath
		XCTAssertTrue(path.hasPrefix("file://"))
		XCTAssertTrue(path.hasSuffix("/notes.txt"))
		XCTAssertEqual(path.excludingDocumentDirectoryPath, "notes.txt")
	}
	
}
