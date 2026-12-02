import 'package:fledge_flex/core/result/app_failure.dart';

export 'package:fledge_flex/core/result/app_failure.dart';

/// Outcome of an operation that can fail. Repositories return this instead
/// of throwing, so the UI never needs try/catch.
///
/// ```dart
/// switch (await repository.login(email, password)) {
///   case Success(:final value): emit(LoginState.success(value));
///   case Failure(:final failure): emit(LoginState.failure(failure));
/// }
/// ```
sealed class Result<T> {
  const new();
}

final class Success<T> extends Result<T> {
  const new(this.value);

  final T value;
}

final class Failure<T> extends Result<T> {
  const new(this.failure);

  final AppFailure failure;
}
