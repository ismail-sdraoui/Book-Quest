class Book {
  final String title;
  final String url;
  final String imageUrl;
  final String author;
  final String genre;
  final String pages;
  final String size;
  final String summary;
  final String pdfLink;
  final String publishDate;
  final String? authorUrl;

  Book({
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.author,
    required this.genre,
    required this.pages,
    required this.size,
    required this.summary,
    required this.pdfLink,
    required this.publishDate,
    this.authorUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'],
      url: json['url'],
      imageUrl: json['imageUrl'],
      author: json['author'],
      genre: json['genre'],
      pages: json['pages'],
      size: json['size'],
      summary: json['summary'],
      pdfLink: json['pdfLink'],
      publishDate: json['publishDate'],
      authorUrl: json['authorUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'url': url,
      'imageUrl': imageUrl,
      'author': author,
      'genre': genre,
      'pages': pages,
      'size': size,
      'summary': summary,
      'pdfLink': pdfLink,
      'publishDate': publishDate,
      'authorUrl': authorUrl,
    };
  }
}
