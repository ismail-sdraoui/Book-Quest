import 'package:book_quest/models/book.dart';

class Author {
  final String name;

  final String imageUrl;
  final String biography;
  final String authorUrl;
  final List<Book> popularBooks;

  Author({
    required this.name,
    required this.imageUrl,
    required this.biography,
    required this.popularBooks,
    required this.authorUrl,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      name: json['name'],
      imageUrl: json['imageUrl'],
      biography: json['biography'],
      popularBooks: List<Book>.from(json['popularBooks']),
      authorUrl: json['authorUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'biography': biography,
      'popularBooks': popularBooks,
      'authorUrl': authorUrl,
    };
  }
}
