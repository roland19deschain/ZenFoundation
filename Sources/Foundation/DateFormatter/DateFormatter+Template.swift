import Foundation

public extension DateFormatter {
	
	/// Creates a date formatter with the given locale and the date format generated from a template for it.
	///
	/// The template specifies only which date components to include: their order, separators and other text
	/// come from the locale, which the formatter also uses for the names of months and weekdays.
	///
	/// ```swift
	/// let formatter = DateFormatter(template: "MMMMd")
	/// formatter.string(from: date) // "December 18" for English, "18 декабря" for Russian
	/// ```
	///
	/// - Parameters:
	///   - template: The date format patterns to include, such as `"MM"`, `"d"` or `"h"`.
	///   - options: Reserved, pass `0`.
	///   - locale: The locale of the formatter. Defaults to the locale that tracks the current preferences of the user.
	///   - timeZone: The time zone of the formatter. Defaults to the time zone that tracks the current
	///     time zone of the system.
	convenience init(
		template: String,
		options: Int = 0,
		locale: Locale = .autoupdatingCurrent,
		timeZone: TimeZone = .autoupdatingCurrent
	) {
		self.init()
		self.locale = locale
		self.timeZone = timeZone
		self.dateFormat = DateFormatter.dateFormat(
			fromTemplate: template,
			options: options,
			locale: locale
		)
	}
	
}
