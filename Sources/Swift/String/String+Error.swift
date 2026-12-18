import Foundation

/// Allows throwing a string as an error.
///
/// ```swift
/// throw "The file is corrupted"
/// ```
extension String: @retroactive Error {}

extension String: @retroactive LocalizedError {
	
	/// The string itself.
	public var errorDescription: String? {
		self
	}
	
}
