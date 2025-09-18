import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'presentation/controllers/auth_controller.dart';
import 'presentation/pages/chatbot_page.dart';
import 'presentation/pages/login_page.dart';
import 'presentation/pages/signup_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authController = Get.put(AuthController(), permanent: true);
  await authController.checkLoginStatus();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Obx(() {
      return GetMaterialApp(
        title: 'Clean Chat App',
        debugShowCheckedModeBanner: false,
        initialRoute: authController.isLoggedIn.value ? '/chat' : '/login',
        getPages: [
          GetPage(name: '/login', page: () => LoginPage()),
          GetPage(name: '/signup', page: () => SignupPage()),
          GetPage(name: '/chat', page: () => ChatbotPage()),
        ],
      );
    });
  }
}
