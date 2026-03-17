class AuthService {
  static final Map<String, Map<String, String>> _users = {};

  /// Register user
  static String register({
    required String role,
    required String name,
    required String email,
    required String password,
  }) {
    final key = "$role-$email";

    if (_users.containsKey(key)) {
      return "User already exists";
    }

    _users[key] = {
      "name": name,
      "email": email,
      "password": password,
      "role": role,
    };

    return "success";
  }

  /// Login user
  static bool login({
    required String role,
    required String email,
    required String password,
  }) {
    final key = "$role-$email";

    if (_users.containsKey(key)) {
      return _users[key]!["password"] == password;
    }

    return false;
  }
}
