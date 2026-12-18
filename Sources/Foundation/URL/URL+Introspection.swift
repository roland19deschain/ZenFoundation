import Foundation

public extension URL {
	
	/// A Boolean value indicating whether the resource at the URL is a directory.
	///
	/// - Throws: An error of `resourceValues(forKeys:)`, for example if the resource does not exist.
	var isDirectory: Bool {
		get throws {
			try resourceValues(forKeys: [.isDirectoryKey]).isDirectory == true
		}
	}
	
	/// A Boolean value indicating whether the resource at the URL is reachable.
	///
	/// - Throws: The error of `checkResourceIsReachable()` if the resource is not reachable.
	var isReachable: Bool {
		get throws {
			try checkResourceIsReachable()
		}
	}
	
}
