import 'package:foodie_admin/core/error/app_exception.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ErrorMapper {
  ErrorMapper._();

  static AppFailure toFailure(Object error) {
    if (error is AppFailure) return error;

    if (error is AuthException) {
      return AuthFailure(error.message, code: error.statusCode);
    }

    if (error is PostgrestException) {
      return ServerFailure(error.message, code: error.code);
    }

    if (error is AuthAppException) {
      return AuthFailure(error.message, code: error.code);
    }

    if (error is ServerException) {
      return ServerFailure(error.message, code: error.code);
    }

    if (error is CacheException) {
      return CacheFailure(error.message, code: error.code);
    }

    if (error is ValidationException) {
      return ValidationFailure(error.message, code: error.code);
    }

    if (error is UnknownAppException) {
      return UnknownFailure(message: error.message, code: error.code);
    }

    return const UnknownFailure(
      message: 'An unexpected error occurred. Please try again.',
    );
  }
}
