import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider = StateNotifierProvider<AuthNotifier, bool>((ref) => AuthNotifier());

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(false);

  Future<void> loginMock(String email, String password) async {
    // Simula delay de login
    await Future.delayed(const Duration(milliseconds: 400));
    state = true;
  }

  void logout() {
    state = false;
  }
}
