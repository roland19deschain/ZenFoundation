import Foundation

public extension Scanner {
	
	/// Scans a decimal floating-point number and returns it as a `Double`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	///
	/// ```swift
	/// Scanner(string: "3.5 kg").scanDouble // 3.5
	/// ```
	var scanDouble: Double? {
		scanDouble()
	}
	
	/// Scans a decimal floating-point number and returns it as a `Float`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanFloat: Float? {
		scanFloat()
	}
	
	/// Scans a decimal integer and returns it as an `Int`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanInt: Int? {
		scanInt()
	}
	
	/// Scans a decimal integer and returns it as an `Int32`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanInt32: Int32? {
		scanInt32()
	}
	
	/// Scans a decimal integer and returns it as an `Int64`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanInt64: Int64? {
		scanInt64()
	}
	
	/// Scans a decimal unsigned integer and returns it as a `UInt64`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanUInt64: UInt64? {
		scanUInt64()
	}
	
	/// Scans a decimal number and returns it as a `Decimal`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanDecimal: Decimal? {
		scanDecimal()
	}
	
}
