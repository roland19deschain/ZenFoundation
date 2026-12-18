import Foundation

public extension FileManager {
	
	/// Returns the free space of the volume that contains the given directory of the user, in bytes.
	///
	/// - Parameter directory: The directory whose volume to check.
	/// - Returns: The free space, or `nil` if it cannot be determined.
	func deviceRemainingFreeSpace(directory: SearchPathDirectory) -> Int64? {
		guard
			let documentDirectory = NSSearchPathForDirectoriesInDomains(
				directory,
				.userDomainMask,
				true
			).last,
			let systemAttributes = try? attributesOfFileSystem(forPath: documentDirectory),
			let freeSize = systemAttributes[.systemFreeSize] as? NSNumber
		else {
			return nil
		}
		return freeSize.int64Value
	}
	
	/// Returns the free space of the volume that contains the given directory of the user,
	/// formatted with a byte count formatter.
	///
	/// - Parameter directory: The directory whose volume to check.
	/// - Returns: The formatted free space, such as `"12.3 GB"`, or `nil` if it cannot be determined.
	func deviceRemainingFreeSpace(directory: SearchPathDirectory) -> String? {
		guard
			let documentDirectory = NSSearchPathForDirectoriesInDomains(
				directory,
				.userDomainMask,
				true
			).last,
			let systemAttributes = try? attributesOfFileSystem(forPath: documentDirectory),
			let freeSize = systemAttributes[.systemFreeSize] as? NSNumber
		else {
			return nil
		}
		return ByteCountFormatter().string(fromByteCount: freeSize.int64Value)
	}
	
	/// Creates a directory, with the intermediate directories, at the given URL unless the directory exists.
	///
	/// ```swift
	/// try FileManager.default.createDirectoryIfNeeded(URL.documentsDirectory.appendingPathComponent("Exports"))
	/// ```
	///
	/// - Parameter url: The file URL of the directory.
	/// - Throws: The error of `createDirectory(at:withIntermediateDirectories:attributes:)`, for example
	///   if a file that is not a directory exists at the URL.
	func createDirectoryIfNeeded(_ url: URL) throws {
		var isDirectory: ObjCBool = false
		if fileExists(atPath: url.path, isDirectory: &isDirectory), isDirectory.boolValue {
			return
		}
		try createDirectory(
			at: url,
			withIntermediateDirectories: true
		)
	}
	
	/// Creates a directory, with the intermediate directories, at the given URL unless the directory exists.
	///
	/// - Parameter url: The file URL of the directory.
	/// - Throws: The error of `createDirectory(at:withIntermediateDirectories:attributes:)`.
	@available(*, deprecated, renamed: "createDirectoryIfNeeded(_:)")
	func createDirectoryIfNeeeded(_ url: URL) throws {
		try createDirectoryIfNeeded(url)
	}
	
}
