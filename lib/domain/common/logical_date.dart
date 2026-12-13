/// Helpers for logical dates (`YYYY-MM-DD`) used by daily tracking.
///
/// Logical dates are plain calendar dates with no time zone attached, so a
/// streak or completion means the same day on every device. Arithmetic runs
/// on UTC midnights built from the string components, which never drifts
/// across DST boundaries.
abstract final class LogicalDate {
  /// Returns today's logical date in the device's local calendar.
  static String today() => of(DateTime.now());

  /// Formats [value]'s local calendar day as `YYYY-MM-DD`.
  static String of(DateTime value) => _format(value.year, value.month, value.day);

  /// Parses a logical date to a UTC midnight, or null when malformed.
  static DateTime? parse(String value) {
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value);
    if (match == null) return null;
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final parsed = DateTime.utc(year, month, day);
    // DateTime normalizes out-of-range components; reject those inputs.
    if (parsed.year != year || parsed.month != month || parsed.day != day) return null;
    return parsed;
  }

  /// Returns whether [value] is a well-formed logical date.
  static bool isValid(String value) => parse(value) != null;

  /// Adds [days] (may be negative) to a logical date.
  static String addDays(String value, int days) {
    final parsed = parse(value);
    if (parsed == null) return '';
    final shifted = parsed.add(Duration(days: days));
    return _format(shifted.year, shifted.month, shifted.day);
  }

  /// Whole days from [from] to [to]; negative when [to] is earlier.
  static int daysBetween(String from, String to) {
    final a = parse(from);
    final b = parse(to);
    if (a == null || b == null) return 0;
    return b.difference(a).inDays;
  }

  /// Weekday of a logical date: Monday = 1 through Sunday = 7.
  static int weekdayOf(String value) => parse(value)?.weekday ?? 1;

  /// Logical date of the Monday of the week containing [value].
  static String mondayOf(String value) => addDays(value, 1 - weekdayOf(value));

  /// Day-of-month of a logical date, or 0 when malformed.
  static int dayOfMonth(String value) => parse(value)?.day ?? 0;

  /// Month of a logical date, or 0 when malformed.
  static int monthOf(String value) => parse(value)?.month ?? 0;

  /// Year of a logical date, or 0 when malformed.
  static int yearOf(String value) => parse(value)?.year ?? 0;

  /// Whole months from [from] to [to], ignoring the day components.
  static int monthsBetween(String from, String to) => (yearOf(to) - yearOf(from)) * 12 + (monthOf(to) - monthOf(from));

  /// Last day of the given month (leap-year aware).
  static int daysInMonth(int year, int month) => DateTime.utc(year, month + 1, 0).day;

  static String _format(int year, int month, int day) => '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
}
