import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthState extends Equatable {
  final User? user;
  final bool loading;
  final String? error;

  const AuthState({required this.user, this.loading = false, this.error});

  AuthState copyWith({User? user, bool? loading, String? error}) {
    return AuthState(
      user: user,
      loading: loading ?? this.loading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [user?.uid, loading, error];
}
