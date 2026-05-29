import 'dart:convert';

// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:lesson_tasks/features/users/model/user_model.dart';

class UserRepo {
  final String Apiurl = "https://68a9cff5b115e67576ec277d.mockapi.io/users";
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse(Apiurl),
        headers: {"Accept": "application/json"},
      );
      final data = jsonDecode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw data.toString();
      }
      return (data as List).map((e) => UserModel.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel> createUser(UserModel user) async {
    try {
      final response = await http.post(
        Uri.parse(Apiurl),
        headers: {
          "Accept": "application/json",
          "Content-type": "application/json",
        },
        body: jsonEncode(user.toJson()),
      );
      final Map data = jsonDecode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw data.toString();
      }
      return UserModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel> editUser(UserModel user) async {
    try {
      final response = await http.post(
        Uri.parse("$Apiurl/${user.id}"),
        headers: {
          "Accept": "application/json",
          "Content-type": "application/json",
        },
        body: jsonEncode(user.toJson()),
      );
      final Map data = jsonDecode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw data.toString();
      }
      return UserModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel> deleteUser(String id) async {
    try {
      final response = await http.post(
        Uri.parse("$Apiurl/$id"),
        headers: {
          "Accept": "application/json",
          "Content-type": "application/json",
        },
      );
      final Map data = jsonDecode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw data.toString();
      }
      return UserModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }
}
