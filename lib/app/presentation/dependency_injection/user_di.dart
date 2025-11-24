import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/usecases/get_all_users.dart';
import '../../domain/usecases/get_user_by_id.dart';
import '../../domain/usecases/create_user.dart';
import '../providers/user_provider.dart';

class UserDI {
  // Método estático para crear el UserProvider totalmente armado
  static UserProvider buildUserProvider() {
    // ---------------------------
    // 1. Datasource
    // ---------------------------
    final UserRemoteDataSource dataSource = UserRemoteDataSourceImpl('https://jsonplaceholder.typicode.com');

    // ---------------------------
    // 2. Repository Implementation
    // ---------------------------
    final repository = UserRepositoryImpl(dataSource);

    // ---------------------------
    // 3. UseCases
    // ---------------------------
    final getAllUsersUsecase = GetAllUsers(repository);
    final getUserByIdUsecase = GetUserById(repository);
    final createUserUsecase = CreateUser(repository);

    // ---------------------------
    // 4. Provider (equivalente al Controller)
    // ---------------------------
    final provider = UserProvider(
      getAllUsersUsecase,
      getUserByIdUsecase,
      createUserUsecase,
    );

    return provider;
  }
}
