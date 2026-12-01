import 'package:equatable/equatable.dart';

class BookDetails extends Equatable {
  final String? description;
  final String? key;
  final List<String>? subjects;
  final int? revision;

  const BookDetails({this.description, this.key, this.subjects, this.revision});

  static String? _parseDescription(dynamic rawDesc) {
  if (rawDesc == null) return null;
  if (rawDesc is String) return rawDesc;
  if (rawDesc is Map<String, dynamic>) {
    return rawDesc['value']?.toString();
  }
  return rawDesc.toString();
}

  factory BookDetails.fromJson(Map<String, dynamic> json) => BookDetails(
    description: _parseDescription(json['description']),
    key: json['key'] as String?,
    subjects: (json['subjects'] as List<dynamic>?)
        ?.map((e) => e.toString())
        .toList(),
    revision: json['revision'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'description': description,
    'key': key,
    'subjects': subjects,
    'revision': revision,
  };

  @override
  List<Object?> get props {
    return [description, key, subjects, revision];
  }
}
