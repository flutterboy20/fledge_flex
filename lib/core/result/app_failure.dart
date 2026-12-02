import 'package:flutter/foundation.dart';

/// Every way an operation can fail, as seen by the UI.
@immutable
sealed class AppFailure {
  const new(this.message);

  final String message;

  @override
  bool operator ==(Object other) =>
      other.runtimeType == runtimeType &&
      other is AppFailure &&
      other.message == message;

  @override
  int get hashCode => Object.hash(runtimeType, message);
}

final class NetworkFailure extends AppFailure {
  const new([super.message = 'No internet connection']);
}

final class TimeoutFailure extends AppFailure {
  const new([super.message = 'The request timed out']);
}

final class UnauthorizedFailure extends AppFailure {
  const new([super.message = 'Your session has expired']);
}

final class ServerFailure extends AppFailure {
  const new(super.message, {this.statusCode});

  final int? statusCode;
}

final class UnknownFailure extends AppFailure {
  const new([super.message = 'Something went wrong']);
}
