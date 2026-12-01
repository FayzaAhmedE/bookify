import 'package:bloc/bloc.dart';
import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/home/data/models/book_details/book_details.dart';
import 'package:bookify/features/home/data/models/rating/rating.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

part 'book_details_state.dart';

class BookDetailsCubit extends Cubit<BookDetailsState> {
  BookDetailsCubit(this.homeRepo, this.bookKey)
      : super(BookDetailsInitial());

  final HomeRepo homeRepo;
  final String bookKey;

  Future<void> fetchBookDetails() async {
    emit(BookDetailsLoading());

    final results = await Future.wait([
      homeRepo.fetchBooksDetails(bookKey: bookKey),
      homeRepo.fetchRatings(bookKey: bookKey),
    ]);

    final detailsResult = results[0] as Either<Failure, BookDetails>;
    final ratingResult = results[1] as Either<Failure, Rating>;

    detailsResult.fold(
      (failure) {
        emit(BookDetailsFailure(errMsg: failure.errMsg));
      },
      (bookDetails) {
        Rating? ratingData;
        ratingResult.fold((failure) => null, (rating) => ratingData = rating);
        emit(BookDetailsSuccess(bookDetails: bookDetails, rating: ratingData));
      },
    );
  }
}