class Serie {
  final String name;
  final String imageUrl;
  final String seriesUrl;
  final String description;

  Serie({
    required this.name,
    required this.imageUrl,
    required this.seriesUrl,
    this.description = '',
  });

  // A factory method to create a Series object from JSON or map
  factory Serie.fromJson(Map<String, dynamic> json) {
    return Serie(
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      seriesUrl: json['seriesUrl'] as String,
      description: json['description'] as String? ?? '', // Optional description
    );
  }

  // A method to convert Series object to JSON or map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'seriesUrl': seriesUrl,
      'description': description,
    };
  }
}
