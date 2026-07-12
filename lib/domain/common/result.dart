import 'package:questify/domain/common/app_error.dart';

/// A discriminated union representing success or failure of an operation.
class Result<T> {
  final T? value;
  final AppError? error;

  bool get isSuccess => error == null;
  bool get isFailure => error != null;

  const Result._({this.value, this.error});

  /// Creates a successful result wrapping [value].
  factory Result.success(T value) => Result._(value: value);

  /// Creates a failed result with [error] details.
  factory Result.failure(AppError error) => Result._(error: error);
}
