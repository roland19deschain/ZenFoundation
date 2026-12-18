import Foundation

/// Returns a predicate that evaluates to `true` when both predicates do.
///
/// ```swift
/// let adult = NSPredicate(format: "age >= 18") && NSPredicate(format: "hasCard == YES")
/// ```
///
/// - Parameters:
///   - lhs: The first predicate.
///   - rhs: The second predicate.
/// - Returns: The conjunction of the predicates.
public func && (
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
public func || (
	lhs: NSPredicate,
	rhs: NSPredicate
) -> NSPredicate {
	lhs.or(rhs)
}
