part of 'book_details_cubit.dart';

sealed class BookDetailsState extends Equatable {
  const BookDetailsState();

  @override
  List<Object?> get props => [];
}

final class BookDetailsInitial extends BookDetailsState {}

final class BookDetailsLoading extends BookDetailsState {}

final class BookDetailsSuccess extends BookDetailsState {
  final BookDetails bookDetails;
  final Rating? rating;

  const BookDetailsSuccess({
    required this.bookDetails,
    this.rating,
  });

  @override
  List<Object?> get props => [bookDetails, rating];
}

final class BookDetailsFailure extends BookDetailsState {
  final String errMsg;

  const BookDetailsFailure({required this.errMsg});

  @override
  List<Object?> get props => [errMsg];
}