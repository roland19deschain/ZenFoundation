import Foundation

public extension URL {
	
	/// The available capacity of the volume that contains the resource, in bytes.
	///
	/// - Throws: An error of `resourceValues(forKeys:)`, or a `String` error if the value is unavailable.
	var availableDiskSpace: Int {
		get throws {
			guard let value = try resourceValues(forKeys: [
				.volumeAvailableCapacityKey
			]).volumeAvailableCapacity else {
				throw "resource value for key `volumeAvailableCapacityKey` not found"
			}
			return value
		}
	}
	
	/// The total capacity of the volume that contains the resource, in bytes.
	///
	/// - Throws: An error of `resourceValues(forKeys:)`, or a `String` error if the value is unavailable.
	var totalDiskSpace: Int {
		get throws {
			guard let value = try resourceValues(forKeys: [
				.volumeTotalCapacityKey
			]).volumeTotalCapacity else {
				throw "resource value for key `volumeTotalCapacityKey` not found"
			}
			return value
		}
	}
	
	/// Returns the disk space allocated for the files of the directory, in bytes.
	///
	/// - Parameter includingSubfolders: Pass `true` to include the contents of the subdirectories.
	/// - Returns: The total allocated size of the files.
	/// - Throws: A `String` error if the URL is not a reachable directory, or an error of `FileManager`.
	func directoryOccupiedDiskSize(
		includingSubfolders: Bool = false
	) throws -> Int {
		guard try isDirectory else {
			throw "resource isn't a directory"
		}
		guard try isReachable else {
			throw "resource isn't reachable"
		}
		if includingSubfolders {
			guard let urls = FileManager.default.enumerator(
				at: self,
				includingPropertiesForKeys: nil
			)?.allObjects as? [URL] else {
				throw "file manager / directory contents reading error"
			}
			return try urls.lazy.reduce(0) {
				(try $1.resourceValues(forKeys: [
					.totalFileAllocatedSizeKey
				]).totalFileAllocatedSize ?? 0) + $0
			}
		} else {
			return try FileManager.default.contentsOfDirectory(
				at: self,
				includingPropertiesForKeys: nil
			).lazy.reduce(0) {
				(try $1.resourceValues(forKeys: [
					.totalFileAllocatedSizeKey
				]).totalFileAllocatedSize ?? 0) + $0
			}
		}
	}
	
	/// Returns the disk space allocated for the files of the directory, formatted as a file size.
	///
	/// - Parameter includingSubfolders: Pass `true` to include the contents of the subdirectories.
	/// - Returns: The formatted size, such as `"1.2 MB"`.
	/// - Throws: A `String` error if the URL is not a reachable directory, or an error of `FileManager`.
	func directoryOccupiedDiskSize(
		includingSubfolders: Bool = false
	) throws -> String {
		let size: Int = try directoryOccupiedDiskSize(
			includingSubfolders: includingSubfolders
		)
		let byteCountFormatter = ByteCountFormatter()
		byteCountFormatter.countStyle = .file
		guard let byteCount = byteCountFormatter.string(for: size) else {
			throw "bytes formatting error"
		}
		return byteCount
	}
	
}
