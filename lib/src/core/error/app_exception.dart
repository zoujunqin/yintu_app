sealed class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() {
    final causeText = cause == null ? '' : ' Cause: $cause';
    return '$runtimeType: $message$causeText';
  }
}

final class NetworkException extends AppException {
  const NetworkException(super.message, {super.cause});
}

final class UnexpectedAppException extends AppException {
  const UnexpectedAppException(super.message, {super.cause});
}
