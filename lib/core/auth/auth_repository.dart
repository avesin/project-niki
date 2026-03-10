import 'dart:async';

import 'package:niki/shared/models/user.dart';

abstract class AuthRepository {
  Stream<User?> authStateChanges();
  Future<void> signIn(String email, String password);
  Future<void> signOut();
  User? get currentUser;
}

class InMemoryAuthRepository implements AuthRepository {
  final _authState = StreamController<User?>(sync: true);
  User? _user;

  InMemoryAuthRepository() {
    _authState.add(null);
  }

  @override
  User? get currentUser => _user;

  @override
  Stream<User?> authStateChanges() => _authState.stream;

  @override
  Future<void> signIn(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email.contains("@admin") && password == "password123") {
      _user = User(id: '123', email: email);
      _authState.add(_user);
    } else {
      throw Exception("Login Gagal: Email atau Password salah.");
    }
  }

  @override
  Future<void> signOut() async {
    _user = null;
    _authState.add(null);
  }

  void dispose() => _authState.close();
}
