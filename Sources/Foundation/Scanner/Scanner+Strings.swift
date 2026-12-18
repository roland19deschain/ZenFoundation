import Foundation

public extension Scanner {
	
	/// Scans the given string and returns it, or returns `nil` if the scanner is not at the string.
	///
	/// - Parameter string: The string to scan.
	/// - Returns: The scanned string, or `nil`.
	func scan(
		string: String
	) -> String? {
		scanString(string)
	}
	
	/// Scans the characters up to the given string, or to the end, and returns them.
	///
	/// ```swift
	/// let scanner = Scanner(string: "key=value")
	/// scanner.scanUp(to: "=") // "key"
	/// ```
	///
	/// - Parameter string: The string to stop at; it is not scanned.
	/// - Returns: The scanned characters, or `nil` if the scanner is at the end or at `string`.
	func scanUp(to string: String) -> String? {
		scanUpToString(string)
	}
	
}
