import 'package:dio/dio.dart';
import '../models/models.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  final Dio _dio = Dio(BaseOptions(baseUrl: baseUrl));

  Future<List<User>> getUsers() async {
    final res = await _dio.get('/users');
    return (res.data as List).map((e) => User.fromJson(e)).toList();
  }

  Future<List<Post>> getPostsByUser(int userId) async {
    final res = await _dio.get('/posts', queryParameters: {'userId': userId});
    return (res.data as List).map((e) => Post.fromJson(e)).toList();
  }

  Future<List<Comment>> getCommentsByPost(int postId) async {
    final res = await _dio.get('/posts/$postId/comments');
    return (res.data as List).map((e) => Comment.fromJson(e)).toList();
  }

  Future<List<Album>> getAlbumsByUser(int userId) async {
    final res = await _dio.get('/albums', queryParameters: {'userId': userId});
    return (res.data as List).map((e) => Album.fromJson(e)).toList();
  }

  Future<List<Photo>> getPhotosByAlbum(int albumId) async {
    final res = await _dio.get('/albums/$albumId/photos');
    return (res.data as List).map((e) => Photo.fromJson(e)).toList();
  }

  Future<List<Todo>> getTodosByUser(int userId) async {
    final res = await _dio.get('/todos', queryParameters: {'userId': userId});
    return (res.data as List).map((e) => Todo.fromJson(e)).toList();
  }
}
