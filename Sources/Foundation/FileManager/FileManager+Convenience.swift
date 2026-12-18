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
	
	/// Creates a directory, with the intermediate directories, at the given URL unless something exists there.
	///
	/// - Parameter url: The file URL of the directory.
	/// - Throws: The error of `createDirectory(at:withIntermediateDirectories:attributes:)`.
	func createDirectoryIfNeeeded(_ url: URL) throws {
		var isDirectory: ObjCBool = true
		guard !fileExists(
			atPath: url.path,
			isDirectory: &isDirectory
		) else {
			return
		}
		do {
			try createDirectory(
				at: url,
				withIntermediateDirectories: true
			)
		} catch {
			throw error
		}
	}
	
}
