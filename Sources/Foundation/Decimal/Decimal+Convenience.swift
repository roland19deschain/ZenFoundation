import Foundation

public extension Decimal {
	
	/// The value of the decimal as a `Double`, with a possible loss of precision.
	///
	/// ```swift
	/// Decimal(string: "1.25")?.doubleValue // 1.25
	/// ```
	var doubleValue: Double {
		NSDecimalNumber(decimal: self).doubleValue
	}
	
	/// The value of the decimal as an `Int`, with the fractional part truncated.
	///
	/// ```swift
	/// Decimal(string: "-1.75")?.intValue // -1
	/// ```
	var intValue: Int {
		NSDecimalNumber(decimal: self).intValue
	}
	
	/// The locale-independent string representation of the decimal.
	///
	/// ```swift
	/// Decimal(string: "1.50")?.stringValue // "1.5"
	/// ```
	var stringValue: String {
		NSDecimalNumber(decimal: self).stringValue
	}
	
	/// A Boolean value indicating whether the value is less than zero.
	var isNegative: Bool {
		self < .zero
	}
	
	/// Returns the value rounded to the given number of fractional digits.
	///
	/// ```swift
	/// Decimal(string: "2.345")?.rounded(2) // 2.35
	/// Decimal(string: "2.345")?.rounded(2, mode: .down) // 2.34
	/// ```
	///
	/// - Parameters:
	///   - scale: The number of fractional digits to keep; a negative value rounds to tens, hundreds and so on.
	///   - mode: The rounding mode.
	/// - Returns: The rounded value.
	func rounded(
		_ scale: Int = 0,
		mode: RoundingMode = .plain
	) -> Decimal {
		var result = Decimal()
		var value = self
		NSDecimalRound(&result, &value, scale, mode)
		return result
	}
	
}
