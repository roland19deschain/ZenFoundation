import Foundation

public extension NSPredicate {
	
	/// Returns a predicate that evaluates whether the string at the given key path is neither empty nor `nil`.
	///
	/// The receiver is not used: the method returns a new predicate.
	///
	/// - Parameter keyPath: The key path of a `String` property.
	/// - Returns: A predicate on the property.
	func stringNotEmpty(_ keyPath: String) -> NSPredicate {
		NSPredicate(format: "%K != '' AND %K != nil", keyPath, keyPath)
	}
	
	/// Returns a predicate that evaluates whether the length of the string at the given key path is equal to the value.
	///
	/// The receiver is not used: the method returns a new predicate. The `%K.length` syntax does not work
	/// with key paths that start with `/`.
	///
	/// - Parameters:
	///   - keyPath: The key path of a `String` property.
	///   - value: The length to compare with.
	/// - Returns: A predicate on the property.
	func stringLength(
		_ keyPath: String,
		equalTo value: CVarArg
	) -> NSPredicate {
		NSPredicate(
			format: "%K.length == %@",
			argumentArray: [keyPath, value]
		)
	}
	
	/// Returns a predicate that evaluates whether the value at the given key path is equal to the value.
	///
	/// The value is passed to the predicate as an argument, never as a part of the format string,
	/// so any value is compared literally.
	///
	/// ```swift
	/// NSPredicate.keyPath("name", equalTo: "John") // name == "John"
	/// NSPredicate.keyPath("age", equalTo: 30) // age == 30
	/// ```
	///
	/// - Parameters:
	///   - keyPath: The key path of the property.
	///   - value: The value to compare with.
	/// - Returns: A predicate on the property.
	static func keyPath(
		_ keyPath: String,
		equalTo value: CVarArg
	) -> NSPredicate {
		NSPredicate(
			format: "%K == %@",
			argumentArray: [keyPath, value]
		)
	}
	
	/// Returns a predicate that evaluates whether the value at the given key path is one of the values.
	///
	/// A single value is compared with `==`, several values with `IN`.
	///
	/// ```swift
	/// NSPredicate.values(["John", "Anna"], contains: "name") // name IN {"John", "Anna"}
	/// ```
	///
	/// - Parameters:
	///   - values: The allowed values.
	///   - keyPath: The key path of the property.
	/// - Returns: A predicate on the property.
	static func values(
		_ values: [CVarArg],
		contains keyPath: String
	) -> NSPredicate {
		guard
			values.count == 1,
			let first = values.first
		else {
			return NSPredicate(
				format: "%K IN %@",
				argumentArray: [keyPath, values]
			)
		}
		return self.keyPath(
			keyPath,
			equalTo: first
		)
	}
	
	/// Returns a predicate that evaluates whether the value at the given key path lies within the closed range.
	///
	/// ```swift
	/// NSPredicate.keyPath("age", within: 18...65) // age >= 18 AND age <= 65
	/// ```
	///
	/// - Parameters:
	///   - keyPath: The key path of a numeric property.
	///   - range: The allowed values, including the upper bound.
	/// - Returns: A predicate on the property.
	static func keyPath(
		_ keyPath: String,
		within range: CountableClosedRange<Int>
	) -> NSPredicate {
		NSPredicate(
			format: "%K >= %@ AND %K <= %@",
			argumentArray: [keyPath, range.lowerBound, keyPath, range.upperBound]
		)
	}
	
	/// Returns a predicate that evaluates whether the value at the given key path lies within the half-open range.
	///
	/// - Parameters:
	///   - keyPath: The key path of a numeric property.
	///   - range: The allowed values, excluding the upper bound.
	/// - Returns: A predicate on the property.
	static func keyPath(
		_ keyPath: String,
		within range: CountableRange<Int>
	) -> NSPredicate {
		NSPredicate(
			format: "%K >= %@ AND %K < %@",
			argumentArray: [keyPath, range.lowerBound, keyPath, range.upperBound]
		)
	}
	
}
