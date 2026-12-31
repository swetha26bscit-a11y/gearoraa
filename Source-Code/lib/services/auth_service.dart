import 'package:flutter/foundation.dart';

class AuthUser {
  final String name;
  final String mobile;

  const AuthUser({required this.name, required this.mobile});
}

class AuthService {
  AuthService._();

  static final ValueNotifier<AuthUser?> currentUser = ValueNotifier<AuthUser?>(null);

  static bool get isLoggedIn => currentUser.value != null;

  static void login({required String mobile, required String name}) {
    currentUser.value = AuthUser(name: name, mobile: mobile);
  }

  static void signUp({required String name, required String mobile}) {
    currentUser.value = AuthUser(name: name, mobile: mobile);
  }

  static void logout() {
    currentUser.value = null;
  }
}
