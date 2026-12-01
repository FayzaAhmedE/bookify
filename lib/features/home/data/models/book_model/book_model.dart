import 'package:equatable/equatable.dart';

class BookModel extends Equatable {
  final List<String>? authorName;
  final int? coverI;
  final String? key;
  final String? title;
  final double? ratingsAverage;
  final int? ratingsCount;

  const BookModel({
    this.authorName,
    this.coverI,
    this.key,
    this.title,
    this.ratingsAverage,
    this.ratingsCount,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) => BookModel(
    authorName: (json['author_name'] as List<dynamic>?)
        ?.map((e) => e.toString())
        .toList(),
    coverI: json['cover_i'] as int?,
    key: json['key'] as String?,
    title: json['title'] as String?,
    ratingsAverage: (json['ratings_average'] as num?)?.toDouble(),
    ratingsCount: json['ratings_count'] as int?,
  );

  factory BookModel.fromSubjectJson(Map<String, dynamic> json) {
    final authorsList = (json['authors'] as List<dynamic>?)
        ?.map((author) {
          if (author is Map<String, dynamic>) {
            return author['name']?.toString() ?? '';
          }
          return author.toString();
        })
        .where((name) => name.isNotEmpty)
        .toList();

    return BookModel(
      authorName: (authorsList != null && authorsList.isNotEmpty)
          ? authorsList
          : null,
      coverI: json['cover_id'] as int?,
      key: json['key'] as String?,
      title: json['title'] as String?,
      ratingsAverage: null,
      ratingsCount: null,
    );
  }

  Map<String, dynamic> toJson() => {
    'author_name': authorName,
    'cover_i': coverI,
    'key': key,
    'title': title,
    'ratings_average': ratingsAverage,
    'ratings_count': ratingsCount,
  };

  @override
  List<Object?> get props {
    return [authorName, coverI, key, title, ratingsAverage, ratingsCount];
  }
}
