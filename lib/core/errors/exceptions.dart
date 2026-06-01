class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalException;

  AppException({
    required this.message,
    this.code,
    this.originalException,
  });

  @override
  String toString() => message;
}

class FirebaseException extends AppException {
  FirebaseException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class NetworkException extends AppException {
  NetworkException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class CacheException extends AppException {
  CacheException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class ValidationException extends AppException {
  ValidationException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class AuthenticationException extends AppException {
  AuthenticationException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class AuthorizationException extends AppException {
  AuthorizationException({
    required super.message,
    super.code,
    super.originalException,
  });
}

class OfflineException extends AppException {
  OfflineException({
    required super.message,
    super.code,
    super.originalException,
  });
}
