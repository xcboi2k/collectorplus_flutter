import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final String? user;

  const AuthState({this.user});
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState();
  }

  void login(String user) {
    state = AuthState(user: user);
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
