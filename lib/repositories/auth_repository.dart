// lib/repositories/auth_repository.dart

import 'package:firebase_auth/firebase_auth.dart';
import '../models/app_user.dart';
import '../core/app_logger.dart';

class AuthRepository {
  final FirebaseAuth _auth;
  final _log = AppLogger.instance;

  AuthRepository(this._auth);

  Stream<AppUser?> authStateChanges() {
    return _auth.authStateChanges().map((user) {
      if (user == null) return null;
      return AppUser(
        uid: user.uid,
        email: user.email,
        displayName: user.displayName,
      );
    });
  }

  AppUser? get currentUser {
    final user = _auth.currentUser;
    if (user == null) return null;
    return AppUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }

  Future<String?> getIdToken() async {
    return _auth.currentUser?.getIdToken();
  }

  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    _log.info('Signing in: $email');
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = cred.user!;
    return AppUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }

  Future<AppUser> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    _log.info('Signing up: $email');
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (displayName != null && displayName.isNotEmpty) {
      await cred.user!.updateDisplayName(displayName);
    }
    final user = cred.user!;
    return AppUser(
      uid: user.uid,
      email: user.email,
      displayName: displayName ?? user.displayName,
    );
  }

  Future<void> resetPassword(String email) async {
    _log.info('Password reset requested: $email');
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> signOut() async {
    _log.info('Signing out');
    await _auth.signOut();
  }
}
