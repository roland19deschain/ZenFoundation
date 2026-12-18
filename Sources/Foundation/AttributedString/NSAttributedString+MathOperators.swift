import Foundation

/// Appends an attributed string to an attributed string.
///
/// ```swift
/// var text = NSAttributedString(string: "Hello")
/// text += NSAttributedString(string: ", world") // "Hello, world"
/// ```
///
/// - Parameters:
///   - lhs: The attributed string to append to.
///   - rhs: The attributed string to append.
public func += (
	lhs: inout NSAttributedString,
	rhs: NSAttributedString
) {
	let string = NSMutableAttributedString(
		attributedString: lhs
	)
	string.append(rhs)
	lhs = string
}

/// Returns a new attributed string formed by appending one attributed string to another.
///
/// ```swift
/// NSAttributedString(string: "Hello") + NSAttributedString(string: ", world") // "Hello, world"
/// ```
///
/// - Parameters:
///   - lhs: The leading attributed string.
///   - rhs: The trailing attributed string.
/// - Returns: The concatenation of the attributed strings.
public func + (
	lhs: NSAttributedString,
	rhs: NSAttributedString
) -> NSAttributedString {
	let string = NSMutableAttributedString(
		attributedString: lhs
	)
	string.append(rhs)
	return NSAttributedString(attributedString: string)
}

/// Appends a string without attributes to an attributed string.
///
/// - Parameters:
///   - lhs: The attributed string to append to.
///   - rhs: The string to append.
public func += (
	lhs: inout NSAttributedString,
	rhs: String
) {
	lhs += NSAttributedString(string: rhs)
}

/// Returns a new attributed string formed by appending a string without attributes to an attributed string.
///
/// - Parameters:
///   - lhs: The leading attributed string.
///   - rhs: The trailing string.
/// - Returns: The concatenation of the strings.
public func + (
	lhs: NSAttributedString,
	rhs: String
) -> NSAttributedString {
	lhs + NSAttributedString(string: rhs)
}
