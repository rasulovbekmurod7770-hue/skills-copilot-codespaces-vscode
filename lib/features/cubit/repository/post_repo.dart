import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:lesson_tasks/features/cubit/models/post_model.dart';

class PostRepo {
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
        headers: {"Accept": "application/json"},
      );
      final List data = jsonDecode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw data.toString();
      }
      return data.map((e) => PostModel.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<PostModel> createPost(PostModel post) async {
    try {
      final response = await http.post(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
        headers: {
          "Accept": "application/json",
          "Content-type": "application/json",
        },
        body: jsonEncode(post.toJson()),
      );
      final Map data = jsonDecode(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw data.toString();
      }
      return PostModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }
}
