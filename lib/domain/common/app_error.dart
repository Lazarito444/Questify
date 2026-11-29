/// An immutable error descriptor with a [code] and optional [params].
///
/// [code] is a constant from [ErrorCodes] used to look up the correct
/// translation in the presentation layer. [params] carries dynamic values
/// (e.g. required amount, available date) to interpolate into the message.
class AppError {
  /// Stable identifier from [ErrorCodes] used to select the translated message.
  final String code;

  /// Values keyed by placeholder name for interpolation into that message.
  final Map<String, dynamic> params;

  /// Creates an error, with [params] left empty when the message needs no values.
  const AppError({required this.code, this.params = const {}});
}
