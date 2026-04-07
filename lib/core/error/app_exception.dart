abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() {
    if (code == null) return message;
    return '$code: $message';
  }
}

class AuthAppException extends AppException {
  const AuthAppException(super.message, {super.code});
}

class ServerException extends AppException {
  const ServerException(super.message, {super.code});
}

class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

class UnknownAppException extends AppException {
  const UnknownAppException({
    String message = 'Something went wrong. Please try again.',
    super.code,
  }) : super(message);
}
