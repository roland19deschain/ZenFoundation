import Foundation

/// Returns a predicate that evaluates to the negation of the given predicate.
///
/// - Parameter rhs: The predicate to negate.
/// - Returns: The negation of the predicate.
public prefix func ! (rhs: NSPredicate) -> NSPredicate {
	rhs.not
}

/// Returns a predicate that evaluates to `true` when both predicates do.
///
/// - Parameters:
///   - lhs: The first predicate.
///   - rhs: The second predicate.
/// - Returns: The conjunction of the predicates.
public func + (
	lhs: NSPredicate,
	rhs: NSPredicate
) -> NSPredicate {
	lhs.and(rhs)
}

/// Returns a predicate that evaluates to `true` when one of the predicates does.
///
/// - Parameters:
///   - lhs: The first predicate.
///   - rhs: The second predicate.
/// - Returns: The disjunction of the predicates.
public func | (
	lhs: NSPredicate,
	rhs: NSPredicate
) -> NSPredicate {
	lhs.or(rhs)
}

/// Returns a predicate that evaluates to `true` when the first predicate does and the second one does not.
///
/// ```swift
/// let adultsWithoutCard = NSPredicate(format: "age >= 18") - NSPredicate(format: "hasCard == YES")
/// ```
///
/// - Parameters:
///   - lhs: The predicate to satisfy.
///   - rhs: The predicate not to satisfy.
/// - Returns: The conjunction of the first predicate and the negation of the second one.
public func - (
	lhs: NSPredicate,
	rhs: NSPredicate
) -> NSPredicate {
	lhs + !rhs
}
