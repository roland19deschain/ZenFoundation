import Foundation

public extension URL {
	
	/// The documents directory of the user.
	///
	/// The same as `URL.documentsDirectory`. Use `URL.cachesDirectory`, `URL.temporaryDirectory`
	/// and `URL.homeDirectory` of Foundation for the other directories.
	static var documentDirectory: URL {
		documentsDirectory
	}
	
}
