enum AuthFailureType {
  network,
  noInternet,
  dnsFailure,
  timeout,
  tooManyRequests,
  server,
  invalidCredentials,
  emailAlreadyExists,
  invalidOtp,
  expiredOtp,
  weakPassword,
  unauthorized,
  sessionError,
  unknown,
}

class AuthFailure implements Exception {
  final AuthFailureType type;
  final String message;

  const AuthFailure({
    required this.type,
    required this.message,
  });
}