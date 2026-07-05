import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/models/user_model.dart';
import 'package:voro_ai/services/mock_auth_service.dart';
import 'package:voro_ai/core/constants/app_enums.dart';

enum AuthStatus { unauthenticated, loading, authenticated }

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? error;

  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.user,
    this.error,
  });

  AuthState copyWith({AuthStatus? status, UserModel? user, String? error}) =>
      AuthState(
        status: status ?? this.status,
        user: user ?? this.user,
        error: error,
      );
}

class AuthNotifier extends StateNotifier<AuthState> {
  final MockAuthService _authService;

  AuthNotifier(this._authService) : super(const AuthState());

  Future<void> signIn(AuthMethod method) async {
    state = state.copyWith(status: AuthStatus.loading);
    try {
      final user = await _authService.signIn(method);
      state = AuthState(status: AuthStatus.authenticated, user: user);
    } catch (e) {
      state = AuthState(
        status: AuthStatus.unauthenticated,
        error: e.toString(),
      );
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    state = const AuthState();
  }
}

final mockAuthServiceProvider = Provider((ref) => MockAuthService());

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(mockAuthServiceProvider));
});




