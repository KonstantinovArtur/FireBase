import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/auth_state_changes.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/sign_up.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthStateChanges _authStateChanges;
  final SignIn _signIn;
  final SignUp _signUp;
  final SignOut _signOut;

  StreamSubscription? _sub;

  AuthCubit({
    required AuthStateChanges authStateChanges,
    required SignIn signIn,
    required SignUp signUp,
    required SignOut signOut,
  })  : _authStateChanges = authStateChanges,
        _signIn = signIn,
        _signUp = signUp,
        _signOut = signOut,
        super(const AuthState(user: null)) {
    _sub = _authStateChanges().listen((user) {
      emit(state.copyWith(user: user, loading: false, error: null));
    });
  }

  Future<void> login(String email, String password) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      await _signIn(email.trim(), password.trim());
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  Future<void> register(String email, String password) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      await _signUp(email.trim(), password.trim());
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  Future<void> logout() async {
    await _signOut();
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
