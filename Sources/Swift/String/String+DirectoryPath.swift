import Foundation

public extension String {
	
	/// The absolute URL string of the file with the receiver as the path relative to the documents directory.
	///
	/// The result is a percent-encoded `file://` URL string, not a file system path.
	///
	/// - Warning: Characters such as spaces are percent-encoded, so `excludingDocumentDirectoryPath`
	///   of the result returns the percent-encoded relative path.
	var includingDocumentDirectoryPath: String {
		URL.documentDirectory.appendingPathComponent(
			self
		).absoluteString
	}
	
	/// The receiver with the absolute URL string of the documents directory removed.
	///
	/// The inverse of `includingDocumentDirectoryPath`.
	var excludingDocumentDirectoryPath: String {
		replacingOccurrences(
			of: URL.documentDirectory.absoluteString,
			with: ""
		)
	}
	
}
