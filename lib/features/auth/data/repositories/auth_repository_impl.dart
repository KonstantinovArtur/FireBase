import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource ds;
  AuthRepositoryImpl(this.ds);

  @override
  Stream<User?> authStateChanges() => ds.authStateChanges();

  @override
  Future<void> signIn(String email, String password) => ds.signIn(email, password);

  @override
  Future<void> signUp(String email, String password) => ds.signUp(email, password);

  @override
  Future<void> signOut() => ds.signOut();

  @override
  User? currentUser() => ds.currentUser();
}
