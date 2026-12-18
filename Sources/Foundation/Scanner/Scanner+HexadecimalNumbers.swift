import Foundation

public extension Scanner {
	
	/// Scans a hexadecimal floating-point number and returns it as a `Double`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanHexDouble: Double? {
		scanDouble(representation: .hexadecimal)
	}
	
	/// Scans a hexadecimal floating-point number and returns it as a `Float`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanHexFloat: Float? {
		scanFloat(representation: .hexadecimal)
	}
	
	/// Scans a hexadecimal integer and returns it as a `UInt32`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number. Values greater than `UInt32.max`
	/// are clamped to `UInt32.max`.
	///
	/// ```swift
	/// Scanner(string: "FF").scanHexInt32 // 255
	/// ```
	var scanHexInt32: UInt32? {
		scanUInt64(representation: .hexadecimal).map {
			UInt32(clamping: $0)
		}
	}
	
	/// Scans a hexadecimal integer and returns it as a `UInt64`, or `nil` if there is none.
	///
	/// Reading the property advances the scanner past the number.
	var scanHexInt64: UInt64? {
		scanUInt64(representation: .hexadecimal)
	}
	
}
