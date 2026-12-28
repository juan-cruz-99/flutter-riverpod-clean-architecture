/// Base class for all domain-level failures.
sealed class Failure implements Exception {
  const Failure(this.message, {this.statusCode});

  /// Human-readable description of what went wrong.
  final String message;

  /// Optional HTTP or platform status code.
  final int? statusCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          statusCode == other.statusCode;

  @override
  int get hashCode => Object.hash(runtimeType, message, statusCode);

  @override
  String toString() => '$runtimeType(message: $message, statusCode: $statusCode)';
}

/// Failure returned when the remote server responds with an error.
final class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.statusCode});
}

/// Failure returned when the device cannot reach the server or times out.
final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'Network connection unavailable. Please try again.',
  ]);
}

/// Failure returned when reading from or writing to local storage fails.
final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Unable to access local storage.']);
}

/// Fallback failure for unhandled exceptions.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'An unexpected error occurred.']);
}
