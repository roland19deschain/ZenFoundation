import XCTest
@testable import ZenFoundation

final class PredicateTests: XCTestCase {
	
	// MARK: - Nested Types
	
	private final class Person: NSObject {
		@objc let name: String
		@objc let age: Int
		@objc let hasCard: Bool
		
		init(name: String, age: Int, hasCard: Bool = false) {
			self.name = name
			self.age = age
			self.hasCard = hasCard
		}
	}
	
	private final class City: NSObject {
		@objc let citizens: [Person]
		
		init(citizens: [Person]) {
			self.citizens = citizens
		}
	}
	
	// MARK: - Stored Properties
	
	private let john = Person(name: "John", age: 30, hasCard: true)
	private let anna = Person(name: "Anna", age: 17)
	private let empty = Person(name: "", age: 50)
	
	// MARK: - Convenience
	
	func testCompoundPredicates() {
		let adult = NSPredicate(format: "age >= 18")
		let hasCard = NSPredicate(format: "hasCard == YES")
		XCTAssertTrue(NSPredicate.alwaysTrue.evaluate(with: anna))
		XCTAssertFalse(NSPredicate.alwaysFalse.evaluate(with: anna))
		XCTAssertTrue(adult.not.evaluate(with: anna))
		XCTAssertTrue(adult.and(hasCard).evaluate(with: john))
		XCTAssertFalse(adult.and(hasCard).evaluate(with: empty))
		XCTAssertTrue(adult.or(hasCard).evaluate(with: empty))
	}
	
	func testOperators() {
		let adult = NSPredicate(format: "age >= 18")
		let hasCard = NSPredicate(format: "hasCard == YES")
		XCTAssertTrue((adult && hasCard).evaluate(with: john))
		XCTAssertTrue((adult || hasCard).evaluate(with: empty))
		XCTAssertTrue((adult + hasCard).evaluate(with: john))
		XCTAssertTrue((adult | hasCard).evaluate(with: empty))
		XCTAssertTrue((!adult).evaluate(with: anna))
		XCTAssertTrue((adult - hasCard).evaluate(with: empty))
		XCTAssertFalse((adult - hasCard).evaluate(with: john))
	}
	
	// MARK: - Matching
	
	func testKeyPathEqualTo() {
		XCTAssertTrue(NSPredicate.keyPath("name", equalTo: "John").evaluate(with: john))
		XCTAssertFalse(NSPredicate.keyPath("name", equalTo: "John").evaluate(with: anna))
		XCTAssertTrue(NSPredicate.keyPath("age", equalTo: 17).evaluate(with: anna))
	}
	
	func testKeyPathEqualToAnyValue() {
		// Values other than `String` used to be interpolated into the format string:
		// "John Smith" could not be parsed, an `NSString` was treated as a key path.
		let smith = Person(name: "John Smith", age: 40)
		XCTAssertTrue(NSPredicate.keyPath("name", equalTo: "John Smith").evaluate(with: smith))
		XCTAssertTrue(NSPredicate.keyPath("name", equalTo: NSString(string: "Anna")).evaluate(with: anna))
		XCTAssertFalse(NSPredicate.keyPath("name", equalTo: "age").evaluate(with: anna))
		XCTAssertTrue(NSPredicate.keyPath("name", equalTo: "' OR 1 == 1 OR name == '").not.evaluate(with: anna))
	}
	
	func testKeyPathWithinRange() {
		// The integer bounds used to be passed to `%@` as `CVarArg`, which crashed.
		XCTAssertTrue(NSPredicate.keyPath("age", within: 18...30).evaluate(with: john))
		XCTAssertFalse(NSPredicate.keyPath("age", within: 18...30).evaluate(with: anna))
		XCTAssertTrue(NSPredicate.keyPath("age", within: 17..<18).evaluate(with: anna))
		XCTAssertFalse(NSPredicate.keyPath("age", within: 18..<30).evaluate(with: john))
	}
	
	func testStringLength() {
		// The integer length used to be passed to `%@` as `CVarArg`, which crashed.
		XCTAssertTrue(NSPredicate.stringLength("name", equalTo: 4).evaluate(with: john))
		XCTAssertFalse(NSPredicate.stringLength("name", equalTo: 3).evaluate(with: john))
		let implicit: NSPredicate = .stringLength("name", equalTo: 4)
		XCTAssertTrue(implicit.evaluate(with: john))
	}
	
	func testValuesContains() {
		let predicate: NSPredicate = .values(["John", "Anna"], contains: "name")
		XCTAssertTrue(predicate.evaluate(with: john))
		XCTAssertTrue(predicate.evaluate(with: anna))
		XCTAssertFalse(predicate.evaluate(with: empty))
		XCTAssertTrue(NSPredicate.values(["Anna"], contains: "name").evaluate(with: anna))
	}
	
	func testStringNotEmpty() {
		let predicate = NSPredicate.stringNotEmpty("name")
		XCTAssertTrue(predicate.evaluate(with: john))
		XCTAssertFalse(predicate.evaluate(with: empty))
	}
	
	// MARK: - Relationships
	
	func testRelationships() {
		let city = City(citizens: [john, anna])
		let emptyCity = City(citizens: [])
		XCTAssertTrue(NSPredicate.relationshipNotEmpty("citizens").evaluate(with: city))
		XCTAssertFalse(NSPredicate.relationshipNotEmpty("citizens").evaluate(with: emptyCity))
		XCTAssertTrue(NSPredicate.relationship("citizens", countMoreThan: 1).evaluate(with: city))
		XCTAssertFalse(NSPredicate.relationship("citizens", countMoreThan: 2).evaluate(with: city))
		XCTAssertTrue(
			NSPredicate.hasAtLeastOne(entityField: "name", equalTo: "Anna", inRelationship: "citizens").evaluate(with: city)
		)
		XCTAssertFalse(
			NSPredicate.hasAtLeastOne(entityField: "name", equalTo: "Bob", inRelationship: "citizens").evaluate(with: city)
		)
		XCTAssertTrue(
			NSPredicate.all(entityField: "name", equalTo: "John", inRelationship: "citizens")
				.evaluate(with: City(citizens: [john]))
		)
		XCTAssertFalse(
			NSPredicate.all(entityField: "name", equalTo: "John", inRelationship: "citizens").evaluate(with: city)
		)
	}
	
}
