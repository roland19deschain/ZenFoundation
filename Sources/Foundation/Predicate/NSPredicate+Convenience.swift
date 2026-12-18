import Foundation

public extension NSPredicate {
	
	/// A predicate that always evaluates to `true`.
	static var alwaysTrue: NSPredicate {
		NSPredicate(value: true)
	}
	
	/// A predicate that always evaluates to `false`.
	static var alwaysFalse: NSPredicate {
		NSPredicate(value: false)
	}
	
	/// A predicate that evaluates to the negation of the receiver.
	///
	/// ```swift
	/// NSPredicate(format: "age > 18").not // NOT age > 18
	/// ```
	var not: NSPredicate {
		NSCompoundPredicate(notPredicateWithSubpredicate: self)
	}
	
	/// Returns a predicate that evaluates to `true` when both the receiver and the given predicate do.
	///
	/// - Parameter predicate: The second predicate.
	/// - Returns: The conjunction of the predicates.
	func and(_ predicate: NSPredicate) -> NSPredicate {
		NSCompoundPredicate(andPredicateWithSubpredicates: [
			self,
			predicate
		])
	}
	
	/// Returns a predicate that evaluates to `true` when the receiver or the given predicate does.
	///
	/// - Parameter predicate: The second predicate.
	/// - Returns: The disjunction of the predicates.
	func or(_ predicate: NSPredicate) -> NSPredicate {
		NSCompoundPredicate(orPredicateWithSubpredicates: [
			self,
			predicate
		])
	}
	
}
