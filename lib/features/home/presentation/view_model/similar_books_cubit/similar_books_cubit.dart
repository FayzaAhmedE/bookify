import 'package:bloc/bloc.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit(this.homeRepo,) : super(SimilarBooksInitial());
  HomeRepo homeRepo;

  Future<void> fetchSimilarBooks({
    required String subject,
  }) async {
    emit(SimilarBooksLoading());
    var res = await homeRepo.fetchSimilarBooks(subject: subject);

    res.fold(
      (failure) {
        emit(SimilarBooksFailure(errMsg: failure.errMsg));
      },
      (books) {
        emit(SimilarBooksSuccess(books: books));
      },
    );
  }
}

