import Foundation

public extension CharacterSet {
	
	/// The characters of the set, in the order of their code points.
	///
	/// Code points that are not valid Unicode scalars, such as surrogates, are skipped.
	///
	/// ```swift
	/// CharacterSet(charactersIn: "cab").characters // ["a", "b", "c"]
	/// ```
	var characters: [Character] {
		codePoints.compactMap { codePoint in
			UnicodeScalar(codePoint).map {
				Character($0)
			}
		}
	}
	
	/// The Unicode code points of the set, in ascending order.
	///
	/// The code points are read from the `bitmapRepresentation` of the set, including the supplementary planes.
	///
	/// ```swift
	/// CharacterSet(charactersIn: "AB").codePoints // [65, 66]
	/// ```
	var codePoints: [Int] {
		var result: [Int] = []
		var plane: Int = 0
		for (i, w) in bitmapRepresentation.enumerated() {
			let k: Int = i % 0x2001
			if k == 0x2000 {
				// plane index byte
				plane = Int(w) << 13
				continue
			}
			let base: Int = (plane + k) << 3
			for j in 0 ..< 8 where w & 1 << j != 0 {
				result.append(base + j)
			}
		}
		return result
	}
	
}
