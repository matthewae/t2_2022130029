class Comment {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;
  final double rating; 

  Comment({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
    this.rating = 0.0, 
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      postId: json['postId'],
      id: json['id'],
      name: json['name'],
      email: json['email'],
      body: json['body'],
      rating: json['rating']?.toDouble() ?? 0.0, 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'postId': postId,
      'id': id,
      'name': name,
      'email': email,
      'body': body,
      'rating': rating, 
    };
  }
}