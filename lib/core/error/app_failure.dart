abstract class AppFailure {
  final String message;
  final String? code;

  const AppFailure(this.message, {this.code});
}

class AuthFailure extends AppFailure {
  const AuthFailure(super.message, {super.code});
}

class ServerFailure extends AppFailure {
  const ServerFailure(super.message, {super.code});
}

class CacheFailure extends AppFailure {
  const CacheFailure(super.message, {super.code});
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message, {super.code});
}

class UnknownFailure extends AppFailure {
  const UnknownFailure({
    String message = 'Something went wrong. Please try again.',
    super.code,
  }) : super(message);
}
