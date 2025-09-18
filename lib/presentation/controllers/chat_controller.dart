import 'package:get/get.dart';

class ChatController extends GetxController {
  var messages = <Map<String, String>>[].obs;

  void sendMessage(String message) {
    messages.add({'sender': 'user', 'text': message});
    Future.delayed(Duration(milliseconds: 500), () {
      messages.add({'sender': 'bot', 'text': 'You said: $message'});
    });
  }
}
