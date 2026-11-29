import 'package:questify/domain/common/app_error.dart';

/// A discriminated union representing success or failure of an operation.
class Result<T> {
  /// The produced value, or null on failure.
  final T? value;

  /// The failure descriptor, or null on success.
  final AppError? error;

  /// Whether the operation produced a value.
  bool get isSuccess => error == null;

  /// Whether the operation failed with an [AppError].
  bool get isFailure => error != null;

  const Result._({this.value, this.error});

  /// Creates a successful result wrapping [value].
  factory Result.success(T value) => Result._(value: value);

  /// Creates a failed result with [error] details.
  factory Result.failure(AppError error) => Result._(error: error);
}
