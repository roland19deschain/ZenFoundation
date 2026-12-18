import Foundation

public extension NSPredicate {
	
	/// Returns a predicate that evaluates whether the to-many relationship at the given key path is not empty.
	///
	/// - Parameter keyPath: The key path of a to-many relationship.
	/// - Returns: A predicate on the relationship.
	static func relationshipNotEmpty(_ keyPath: String) -> NSPredicate {
		relationship(keyPath, countMoreThan: 0)
	}
	
	/// Returns a predicate that evaluates whether the to-many relationship at the given key path
	/// contains more objects than the given number.
	///
	/// ```swift
	/// NSPredicate.relationship("clients", countMoreThan: 10) // clients.@count > 10
	/// ```
	///
	/// - Parameters:
	///   - keyPath: The key path of a to-many relationship.
	///   - count: The number of objects to compare with.
	/// - Returns: A predicate on the relationship.
	static func relationship(
		_ keyPath: String,
		countMoreThan count: Int
	) -> NSPredicate {
		NSPredicate(
			format: "%K.@count > %@",
			argumentArray: [keyPath, count]
		)
	}
	
	/// Returns a predicate that evaluates whether the field of every object in the to-many relationship
	/// is equal to the value.
	///
	/// ```swift
	/// let allClientsHaveCard: NSPredicate = .all(
	/// 	entityField: #keyPath(Person.hasCard),
	/// 	equalTo: NSNumber(booleanLiteral: true).stringValue,
	/// 	inRelationship: #keyPath(Bank.clients)
	/// )
	/// ```
	///
	/// - Parameters:
	///   - entityFieldKeyPath: The key path of the field of the related objects.
	///   - fieldValue: The value to compare the field with.
	///   - relationshipKeyPath: The key path of the to-many relationship.
	/// - Returns: A predicate on the relationship.
	static func all(
		entityField entityFieldKeyPath: String,
		equalTo fieldValue: String,
		inRelationship relationshipKeyPath: String
	) -> NSPredicate {
		NSPredicate(
			format: "SUBQUERY("
			+ "%K, $entity, $entity.%K == %@"
			+ ").@count == %K.@count",
			relationshipKeyPath,
			entityFieldKeyPath,
			fieldValue,
			relationshipKeyPath
		)
	}
	
	/// Returns a predicate that evaluates whether the field of at least one object in the to-many relationship
	/// is equal to the value.
	///
	/// ```swift
	/// let hasJohn: NSPredicate = .hasAtLeastOne(
	/// 	entityField: #keyPath(Person.name),
	/// 	equalTo: "John",
	/// 	inRelationship: #keyPath(City.citizens)
	/// )
	/// ```
	///
	/// - Parameters:
	///   - entityFieldKeyPath: The key path of the field of the related objects.
	///   - fieldValue: The value to compare the field with.
	///   - relationshipKeyPath: The key path of the to-many relationship.
	/// - Returns: A predicate on the relationship.
	static func hasAtLeastOne(
		entityField entityFieldKeyPath: String,
		equalTo fieldValue: String,
		inRelationship relationshipKeyPath: String
	) -> NSPredicate {
		NSPredicate(
			format: "SUBQUERY("
			+ "%K, $entity, $entity.%K == %@"
			+ ").@count > 0",
			relationshipKeyPath,
			entityFieldKeyPath,
			fieldValue
		)
	}
	
}
