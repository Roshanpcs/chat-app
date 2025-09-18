import '../../domain/repositories/auth_repository.dart';
import '../datasources/local_data_source.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final LocalDataSource localDataSource;

  AuthRepositoryImpl(this.localDataSource);

  @override
  Future<bool> login(String email, String password) async {
    final user = await localDataSource.getUser();
    if (user == null) return false;
    return user.email == email && password == '1234';
  }

  @override
  Future<bool> signup(String name, String email, String password) async {
    if (password != '1234') return false;
    final user = UserModel(id: email, name: name, email: email);
    await localDataSource.saveUser(user);
    return true;
  }

  @override
  Future<void> logout() async {
    await localDataSource.clearUser();
  }

  @override
  Future<bool> isLoggedIn() async {
    final user = await localDataSource.getUser();
    return user != null;
  }

  @override
  Future<String?> getLoggedInUserName() async {
    final user = await localDataSource.getUser();
    return user?.name;
  }
}
