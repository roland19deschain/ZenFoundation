import Foundation

public extension Locale {
	
	/// The characters commonly used to write the language of the locale, or `nil` if the locale has none.
	///
	/// The characters are sorted by their code points, so uppercase Latin letters come before lowercase ones.
	///
	/// ```swift
	/// Locale(identifier: "en").alphabet?.prefix(3) // ["A", "B", "C"]
	/// ```
	var alphabet: [Character]? {
		exemplarCharacterSet?.characters
	}
	
}
