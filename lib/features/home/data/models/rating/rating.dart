import 'package:equatable/equatable.dart';

import 'summary.dart';

class Rating extends Equatable {
  final Summary? summary;

  const Rating({this.summary});

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    summary: json['summary'] == null
        ? null
        : Summary.fromJson(json['summary'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'summary': summary?.toJson(),
  };

  @override
  List<Object?> get props => [summary];
}
