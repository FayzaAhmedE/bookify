import 'package:equatable/equatable.dart';

class Summary extends Equatable {
  final double? average;
  final int? count;
  final double? sortable;

  const Summary({this.average, this.count, this.sortable});

  static double? _formatRatingAvg(dynamic average) {
    double rounded = double.parse(average.toStringAsFixed(2));
    return rounded;
  }

  factory Summary.fromJson(Map<String, dynamic> json) => Summary(
    average: (_formatRatingAvg(json['average']) as num?)?.toDouble(),
    count: json['count'] as int?,
    sortable: (json['sortable'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'average': average,
    'count': count,
    'sortable': sortable,
  };

  @override
  List<Object?> get props => [average, count, sortable];
}
