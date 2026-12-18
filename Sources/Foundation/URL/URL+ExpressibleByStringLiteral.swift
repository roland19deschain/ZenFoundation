import Foundation

extension URL: @retroactive ExpressibleByStringLiteral {
	
	/// Creates a URL from a string literal.
	///
	/// ```swift
	/// let url: URL = "https://example.com"
	/// ```
	///
	/// - Precondition: The literal is a valid URL string.
	public init(stringLiteral value: StaticString) {
		guard let url = URL(string: "\(value)") else {
			preconditionFailure("Invalid URL string literal: \(value)")
		}
		self = url
	}
	
}
