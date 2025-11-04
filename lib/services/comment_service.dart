import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/comment.dart';
import 'mock_comments.dart'; // Import mock comments

class CommentService {
  // static const String baseUrl = 'https://jsonplaceholder.typicode.com'; 

  Future<List<Comment>> fetchComments(int postId) async {
    await Future.delayed(Duration(milliseconds: 500));
    return mockComments;
  }

  Future<Comment> createComment(Comment comment) async {
    await Future.delayed(Duration(milliseconds: 500));
    final newId = mockComments.length + 1;
    final newCommentWithId = Comment(
      postId: comment.postId,
      id: newId,
      name: comment.name,
      email: comment.email,
      body: comment.body,
      rating: comment.rating,
    );
    mockComments.add(newCommentWithId);
    return newCommentWithId;
  }
}