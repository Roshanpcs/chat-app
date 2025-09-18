import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';

class AuthController extends GetxController {
  final loginUseCase = LoginUseCase(AuthRepositoryImpl(LocalDataSource()));
  final signupUseCase = SignupUseCase(AuthRepositoryImpl(LocalDataSource()));

  var isLoggedIn = false.obs;
  var userName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool('isLoggedIn') ?? false;
    final savedName = prefs.getString('userName') ?? '';
    isLoggedIn.value = loggedIn;
    userName.value = savedName;
  }

  Future<bool> login(String email, String password) async {
    final result = await loginUseCase(email, password);
    if (result) {
      isLoggedIn.value = true;
      userName.value = email; // or any name you want to save
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', userName.value);
    }
    return result;
  }

  Future<bool> signup(String name, String email, String password) async {
    final result = await signupUseCase(name, email, password);
    if (result) {
      isLoggedIn.value = true;
      userName.value = name;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', userName.value);
    }
    return result;
  }

  Future<void> logout() async {
    isLoggedIn.value = false;
    userName.value = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('userName');
  }
}
