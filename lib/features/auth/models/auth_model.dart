import '../../../core/errors/auth_failure.dart';

enum AuthFlow { login, signup, forgotPassword, signupOtp, resetOtp, resetPassword }
enum AuthStatus { authenticated, unauthenticated, loading }
enum RequestStatus { idle, loading, success, error }

class AuthState {
  final RequestStatus requestStatus;
  final AuthFlow flow;
  final AuthStatus authStatus;
  final AuthFailure? failure;

  const AuthState({
    required this.requestStatus,
    required this.flow,
    required this.authStatus,
    this.failure,
  });

  AuthState copyWith({
    RequestStatus? requestStatus,
    AuthFlow? flow,
    AuthStatus? authStatus,
    AuthFailure? failure,
  }) {
    return AuthState(
      requestStatus: requestStatus ?? this.requestStatus,
      flow: flow ?? this.flow,
      authStatus: authStatus ?? this.authStatus,
      failure: failure,
    );
  }
}