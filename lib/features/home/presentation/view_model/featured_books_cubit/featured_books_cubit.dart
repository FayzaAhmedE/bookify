import 'package:bloc/bloc.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  FeaturedBooksCubit({required this.homeRepo}) : super(FeaturedBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchFeaturedBooks() async {
    if (isClosed) return;
    emit(FeaturedBooksLoading());
    var results = await homeRepo.fetchFeaturedBooks();
    results.fold(
      (failure) {
        if (isClosed) return;
        emit(FeaturedBooksFailure(errMsg: failure.errMsg));
      },
      (books) {
        if (isClosed) return;
        emit(FeaturedBooksSuccess(books: books));
      },
    );
  }
}
