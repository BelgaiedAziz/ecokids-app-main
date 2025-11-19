import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserEntity> login(String email, String password) async {
    final user = await remote.login(email, password);
    return UserModel.fromFirebaseUser(user);
  }

  @override
  Future<UserEntity> register(String name, String email, String password) async {
    final user = await remote.register(name, email, password);
    return UserModel.fromFirebaseUser(user);
  }

  @override
  UserEntity? getCurrentUser() {
    final user = remote.getCurrentUser();
    if (user == null) return null;
    return UserModel.fromFirebaseUser(user);
  }
}
