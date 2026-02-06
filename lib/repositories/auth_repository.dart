class AuthRepository {
  static final List<Map<String, String>> users = [
    {
      'name': 'Usuario Ejemplo',
      'email': 'usuario@ejemplo.com',
      'password': '123456',
    },
    {
      'name': 'Test User',
      'email': 'test@correo.com',
      'password': 'password',
    },
  ];

  bool validateCredentials(String email, String password) {
    return users.any((user) =>
        user['email'] == email.trim() && user['password'] == password.trim());
  }

  bool registerUser({
    required String name,
    required String email,
    required String password,
  }) {
    // Check if user already exists
    if (users.any((user) => user['email'] == email.trim())) {
      return false;
    }

    // Add new user
    users.add({
      'name': name.trim(),
      'email': email.trim(),
      'password': password.trim(),
    });

    return true;
  }

  bool resetPassword(String email) {
    // Check if user exists
    return users.any((user) => user['email'] == email.trim());
  }

  Map<String, String>? getUserByEmail(String email) {
    try {
      return users.firstWhere((user) => user['email'] == email.trim());
    } catch (e) {
      return null;
    }
  }
}