import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<User>> getUsers() async {
    final res = await http.get(Uri.parse('$baseUrl/users'));
    final List data = jsonDecode(res.body);
    return data.map((e) => User.fromJson(e)).toList();
  }

  Future<List<Post>> getPostsByUser(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/posts?userId=$userId'));
    final List data = jsonDecode(res.body);
    return data.map((e) => Post.fromJson(e)).toList();
  }

  Future<List<Comment>> getCommentsByPost(int postId) async {
    final res = await http.get(Uri.parse('$baseUrl/posts/$postId/comments'));
    final List data = jsonDecode(res.body);
    return data.map((e) => Comment.fromJson(e)).toList();
  }

  Future<List<Album>> getAlbumsByUser(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/albums?userId=$userId'));
    final List data = jsonDecode(res.body);
    return data.map((e) => Album.fromJson(e)).toList();
  }

  Future<List<Photo>> getPhotosByAlbum(int albumId) async {
    final res = await http.get(Uri.parse('$baseUrl/albums/$albumId/photos'));
    final List data = jsonDecode(res.body);
    return data.map((e) => Photo.fromJson(e)).toList();
  }

  Future<List<Todo>> getTodosByUser(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/todos?userId=$userId'));
    final List data = jsonDecode(res.body);
    return data.map((e) => Todo.fromJson(e)).toList();
  }
}
