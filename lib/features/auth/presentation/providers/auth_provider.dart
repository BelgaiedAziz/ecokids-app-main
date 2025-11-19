import 'package:flutter/material.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/domain/usecases/login_usecase.dart';
import '../../../auth/domain/usecases/register_usecase.dart';
import '../../../auth/domain/usecases/get_current_user_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;

  UserEntity? user;
  bool isLoading = false;

  AuthProvider({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.getCurrentUserUseCase,
  });

  Future<bool> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      user = await loginUseCase(email, password);
      isLoading = false;
      notifyListeners();
      return true;
    } catch (_) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      user = await registerUseCase(name, email, password);
      isLoading = false;
      notifyListeners();
      return true;
    } catch (_) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void loadCurrentUser() {
    user = getCurrentUserUseCase();
    notifyListeners();
  }
}
