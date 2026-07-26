class BookModel {
  final String title;
  final String publisher;
  final String code;
  final String description;
  final String pdfUrl;
  final String coverUrl;
  final bool isAvailable;

  BookModel({
    required this.title,
    required this.publisher,
    required this.code,
    required this.description,
    required this.pdfUrl,
    required this.coverUrl,
    required this.isAvailable,
  });

  factory BookModel.fromMap(Map<String, dynamic> map) {
    return BookModel(
      title: map['title'] ?? '',
      publisher: map['publisher'] ?? '',
      code: map['code'] ?? '',
      description: map['description'] ?? '',
      pdfUrl: map['pdfUrl'] ?? '',
      coverUrl: map['coverUrl'] ?? '',
      isAvailable: map['isAvailable'] ?? false,
    );
  }
}