import 'package:flutter/material.dart';
import '../models/comment.dart';
import '../services/comment_service.dart';
import 'package:t2_2022130029/widgets/comment_form_widget.dart';

class CommentListWidget extends StatefulWidget {
  final int postId;
  const CommentListWidget({super.key, required this.postId});

  @override
  State<CommentListWidget> createState() => _CommentListWidgetState();
}

class _CommentListWidgetState extends State<CommentListWidget> {
  late Future<List<Comment>> futureComments;
  final CommentService _commentService = CommentService();

  @override
  void initState() {
    super.initState();
    _fetchComments();
  }

  void _fetchComments() {
    setState(() {
      futureComments = _commentService.fetchComments(widget.postId);
    });
  }

  void _showAddCommentForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: CommentFormWidget(
            postId: widget.postId,
            onCommentCreated: () {
              _fetchComments();
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Comment>>(
        future: futureComments,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Comment comment = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  elevation: 4.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          comment.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          comment.email,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < comment.rating ? Icons.star : Icons.star_border,
                              color: Colors.amber,
                              size: 20.0,
                            );
                          }),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          comment.body,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text('No comments found'));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddCommentForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}