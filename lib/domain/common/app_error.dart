/// An immutable error descriptor with a [code] and optional [params].
///
/// [code] is a constant from [ErrorCodes] used to look up the correct
/// translation in the presentation layer. [params] carries dynamic values
/// (e.g. required amount, available date) to interpolate into the message.
class AppError {
  final String code;
  final Map<String, dynamic> params;

  const AppError({required this.code, this.params = const {}});
}
