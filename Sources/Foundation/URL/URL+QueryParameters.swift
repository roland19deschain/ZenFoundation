import Foundation

public extension URL {
	
	/// Returns the URL with the given query parameters added before its existing query items.
	///
	/// The parameters are sorted by name, so the result is the same on every launch of the app.
	///
	/// ```swift
	/// URL(string: "https://example.com/search")?.with(["q": "swift"]) // https://example.com/search?q=swift
	/// ```
	///
	/// - Parameter queryParameters: The names and values of the query parameters to add.
	/// - Returns: The URL with the parameters, or `nil` if the URL cannot be parsed into components.
	func with(_ queryParameters: [String: String]) -> URL? {
		guard var components = URLComponents(
			url: self,
			resolvingAgainstBaseURL: false
		) else {
			return nil
		}
		var queryItems: [URLQueryItem] = queryParameters.sorted {
			$0.key < $1.key
		}.map {
			URLQueryItem(
				name: $0.key,
				value: $0.value
			)
		}
		if let existingQueryItems = components.queryItems {
			queryItems.append(contentsOf: existingQueryItems)
		}
		components.queryItems = queryItems
		return components.url
	}
	
	/// Adds the given query parameters, sorted by name, before the existing query items of the URL.
	///
	/// The URL is not changed if it cannot be parsed into components.
	///
	/// - Parameter queryParameters: The names and values of the query parameters to add.
	mutating func append(_ queryParameters: [String: String]) {
		guard var components = URLComponents(
			url: self,
			resolvingAgainstBaseURL: false
		) else {
			return
		}
		var queryItems: [URLQueryItem] = queryParameters.sorted {
			$0.key < $1.key
		}.map {
			URLQueryItem(
				name: $0.key,
				value: $0.value
			)
		}
		if let existingQueryItems = components.queryItems {
			queryItems.append(contentsOf: existingQueryItems)
		}
		components.queryItems = queryItems
		if let url = components.url {
			self = url
		}
	}
	
}
