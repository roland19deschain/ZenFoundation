import Foundation

public extension URL {
	
	/// The attributes of the file or directory at the URL.
	///
	/// - Throws: An error of `FileManager.attributesOfItem(atPath:)`.
	var attributes: [FileAttributeKey: Any] {
		get throws {
			try FileManager.default.attributesOfItem(atPath: path)
		}
	}
	
	/// The size of the file at the URL, in bytes.
	///
	/// - Throws: An error of `attributes`, or a `String` error if the size is unavailable.
	var fileSize: UInt64 {
		get throws {
			guard let size = try attributes[.size] as? UInt64 else {
				throw "MappingFailure->URL.size"
			}
			return size
		}
	}
	
	/// The size of the file at the URL, formatted as a file size such as `"1.2 MB"`.
	///
	/// - Throws: The error of `fileSize`.
	var fileSizeString: String {
		get throws {
			ByteCountFormatter.string(
				fromByteCount: Int64(try fileSize),
				countStyle: .file
			)
		}
	}
	
	/// The creation date of the file or directory at the URL.
	///
	/// - Throws: An error of `attributes`, or a `String` error if the date is unavailable.
	var creationDate: Date {
		get throws {
			guard let date = try attributes[.creationDate] as? Date else {
				throw "MappingFailure->URL.creationDate"
			}
			return date
		}
	}
	
	/// The modification date of the file or directory at the URL.
	///
	/// - Throws: An error of `attributes`, or a `String` error if the date is unavailable.
	var modificationDate: Date {
		get throws {
			guard let date = try attributes[.modificationDate] as? Date else {
				throw "MappingFailure->URL.modificationDate"
			}
			return date
		}
	}
	
}
