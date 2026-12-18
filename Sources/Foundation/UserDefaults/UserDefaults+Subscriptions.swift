import Foundation

public extension UserDefaults {
	
	/// Accesses the value for the given key, cast to the type of the result.
	///
	/// Assigning `nil` removes the value.
	///
	/// ```swift
	/// UserDefaults.standard["launchCount"] = 5
	/// let launchCount: Int? = UserDefaults.standard["launchCount"] // 5
	/// ```
	///
	/// - Parameter key: The key of the value.
	/// - Warning: Assigning a value that is not a property list type raises an exception.
	subscript<T>(key: String) -> T? {
		get {
			value(forKey: key) as? T
		}
		set {
			set(newValue, forKey: key)
		}
	}
	
	/// Accesses the raw value stored for the given key as a value of a raw representable type.
	///
	/// Assigning `nil` removes the value.
	///
	/// ```swift
	/// enum Theme: String { case light, dark }
	/// UserDefaults.standard["theme"] = Theme.dark
	/// let theme: Theme? = UserDefaults.standard["theme"] // .dark
	/// ```
	///
	/// - Parameter key: The key of the value.
	/// - Warning: Assigning a value whose raw value is not a property list type raises an exception.
	subscript<T: RawRepresentable>(key: String) -> T? {
		get {
			guard let rawValue = value(forKey: key) as? T.RawValue else {
				return nil
			}
			return T(rawValue: rawValue)
		}
		set {
			set(newValue?.rawValue, forKey: key)
		}
	}
	
}
