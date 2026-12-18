import XCTest
@testable import ZenFoundation

final class FileSystemTests: XCTestCase {
	
	// MARK: - Stored Properties
	
	private var directory: URL!
	
	// MARK: - Life Cycle
	
	override func setUpWithError() throws {
		directory = URL.temporaryDirectory.appendingPathComponent(
			"ZenFoundationTests-" + UUID().uuidString,
			isDirectory: true
		)
		try FileManager.default.createDirectory(
			at: directory,
			withIntermediateDirectories: true
		)
	}
	
	override func tearDownWithError() throws {
		try FileManager.default.removeItem(at: directory)
	}
	
	// MARK: - URL
	
	func testDirectories() {
		XCTAssertEqual(URL.documentDirectory, URL.documentsDirectory)
		XCTAssertTrue(URL.cachesDirectory.isFileURL)
		XCTAssertTrue(URL.homeDirectory.isFileURL)
	}
	
	func testStringLiteral() {
		let url: URL = "https://example.com/path"
		XCTAssertEqual(url.host(), "example.com")
		XCTAssertEqual(url.path(), "/path")
	}
	
	func testFileAttributes() throws {
		let file = directory.appendingPathComponent("file.bin")
		try Data(repeating: 1, count: 2_048).write(to: file)
		XCTAssertEqual(try file.fileSize, 2_048)
		XCTAssertFalse(try file.fileSizeString.isEmpty)
		XCTAssertLessThanOrEqual(try file.creationDate, Date())
		XCTAssertLessThanOrEqual(try file.modificationDate, Date())
		XCTAssertFalse(try file.isDirectory)
		XCTAssertTrue(try directory.isDirectory)
		XCTAssertTrue(try file.isReachable)
		XCTAssertThrowsError(try directory.appendingPathComponent("missing").fileSize)
	}
	
	func testDiskSpace() throws {
		XCTAssertGreaterThan(try directory.availableDiskSpace, 0)
		XCTAssertGreaterThan(try directory.totalDiskSpace, 0)
		let fileManager = FileManager.default
		let free: Int64? = fileManager.deviceRemainingFreeSpace(directory: .cachesDirectory)
		let freeString: String? = fileManager.deviceRemainingFreeSpace(directory: .cachesDirectory)
		XCTAssertNotNil(free)
		XCTAssertNotNil(freeString)
	}
	
	func testDirectoryOccupiedDiskSize() throws {
		let subdirectory = directory.appendingPathComponent("sub", isDirectory: true)
		try FileManager.default.createDirectory(at: subdirectory, withIntermediateDirectories: true)
		try Data(repeating: 1, count: 10_000).write(to: directory.appendingPathComponent("a.bin"))
		try Data(repeating: 1, count: 10_000).write(to: subdirectory.appendingPathComponent("b.bin"))
		let topLevel: Int = try directory.directoryOccupiedDiskSize()
		let total: Int = try directory.directoryOccupiedDiskSize(includingSubfolders: true)
		let formatted: String = try directory.directoryOccupiedDiskSize(includingSubfolders: true)
		XCTAssertGreaterThanOrEqual(topLevel, 10_000)
		XCTAssertGreaterThanOrEqual(total, topLevel + 10_000)
		XCTAssertFalse(formatted.isEmpty)
		XCTAssertThrowsError(try directory.appendingPathComponent("a.bin").directoryOccupiedDiskSize() as Int)
	}
	
	func testQueryParameters() throws {
		let url = try XCTUnwrap(URL(string: "https://example.com/search?page=2"))
		XCTAssertEqual(url.with(["q": "swift"])?.absoluteString, "https://example.com/search?q=swift&page=2")
		var mutableURL = url
		mutableURL.append(["q": "swift"])
		XCTAssertEqual(mutableURL.absoluteString, "https://example.com/search?q=swift&page=2")
	}
	
	func testQueryParametersOrderIsDeterministic() throws {
		// The parameters used to follow the iteration order of the dictionary, which differs between launches.
		let url = try XCTUnwrap(URL(string: "https://example.com/search?page=2"))
		let parameters: [String: String] = ["q": "swift", "sort": "date", "lang": "en", "a": "1"]
		XCTAssertEqual(
			url.with(parameters)?.absoluteString,
			"https://example.com/search?a=1&lang=en&q=swift&sort=date&page=2"
		)
		var mutableURL = url
		mutableURL.append(parameters)
		XCTAssertEqual(mutableURL.absoluteString, "https://example.com/search?a=1&lang=en&q=swift&sort=date&page=2")
	}
	
	// MARK: - FileManager
	
	func testCreateDirectoryIfNeeded() throws {
		let nested = directory.appendingPathComponent("a/b", isDirectory: true)
		try FileManager.default.createDirectoryIfNeeded(nested)
		XCTAssertTrue(try nested.isDirectory)
		try FileManager.default.createDirectoryIfNeeded(nested)
		XCTAssertTrue(try nested.isDirectory)
	}
	
	func testCreateDirectoryIfNeededOverFile() throws {
		// A file at the URL used to be taken for the directory, so the method succeeded without creating it.
		let file = directory.appendingPathComponent("Exports")
		try Data("file".utf8).write(to: file)
		XCTAssertThrowsError(try FileManager.default.createDirectoryIfNeeded(file))
		XCTAssertFalse(try file.isDirectory)
	}
	
}
