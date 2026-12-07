abstract class AuthRepository {
  Future<bool> register(String email, String password);
  Future<bool> login(String email, String password);
  Future<bool> loginWithGoogle();
  Future<bool> sendPasswordReset(String email);
  Future<void> logout();
}

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<bool> register(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<bool> loginWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<bool> sendPasswordReset(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
