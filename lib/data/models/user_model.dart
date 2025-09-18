import '../../domain/entities/user.dart';
import 'dart:convert';

class UserModel extends User {
  UserModel({
    required String id,
    required String name,
    required String email,
  }) : super(id: id, name: name, email: email);

  factory UserModel.fromJson(String source) {
    final data = json.decode(source);
    return UserModel(
      id: data['id'],
      name: data['name'],
      email: data['email'],
    );
  }

  String toJson() {
    final data = {
      'id': id,
      'name': name,
      'email': email,
    };
    return json.encode(data);
  }
}
