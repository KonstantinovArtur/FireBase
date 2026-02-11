import 'package:firebase_auth/firebase_auth.dart';
import '../repositories/auth_repository.dart';

class AuthStateChanges {
  final AuthRepository repo;
  AuthStateChanges(this.repo);

  Stream<User?> call() => repo.authStateChanges();
}
