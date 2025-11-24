import 'package:flutter/foundation.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_all_users.dart';
import '../../domain/usecases/get_user_by_id.dart';
import '../../domain/usecases/create_user.dart';

class UserProvider extends ChangeNotifier {
  final GetAllUsers getAllUsersUsecase;
  final GetUserById getUserByIdUsecase;
  final CreateUser createUserUsecase;

  // -----------------
  // ESTADO DE LA UI
  // -----------------
  bool isLoading = false;
  String errorMessage = '';
  List<UserEntity> users = [];
  UserEntity? selectedUser;

  UserProvider(this.getAllUsersUsecase, this.getUserByIdUsecase, this.createUserUsecase) {
    // Equivalente a onInit() de GetX
    loadUsers();
  }

  // -----------------------------
  // 1. OBTENER TODOS LOS USUARIOS
  // -----------------------------
  Future<void> loadUsers() async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final result = await getAllUsersUsecase();
      users = result;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // -----------------------------
  // 2. OBTENER USUARIO POR ID
  // -----------------------------
  Future<void> loadUserById(int id) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final user = await getUserByIdUsecase(id);
      selectedUser = user;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // -----------------------------
  // 3. CREAR USUARIO
  // -----------------------------
  Future<void> createUser(UserEntity newUser) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      await createUserUsecase(newUser);

      // Refrescar lista después de crear, igual que en GetX
      await loadUsers();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
