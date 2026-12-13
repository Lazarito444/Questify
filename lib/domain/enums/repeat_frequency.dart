/// How often a habit repeats, mirroring the Repeat editor's frequency row.
enum RepeatFrequency {
  /// Every N days from the anchor date.
  daily,

  /// On selected weekdays, every Nth week from the anchor week.
  weekly,

  /// On the anchor day-of-month, every Nth month.
  monthly,

  /// On the anchor month/day, every Nth year.
  yearly,
}
