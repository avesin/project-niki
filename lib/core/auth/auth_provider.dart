import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/auth/auth_repository.dart';
import 'package:niki/shared/models/user.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final repo = InMemoryAuthRepository();
  ref.onDispose(() => repo.dispose());
  return repo;
});

final authStatusProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});