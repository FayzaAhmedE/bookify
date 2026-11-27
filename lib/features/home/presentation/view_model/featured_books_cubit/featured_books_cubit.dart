import 'package:bloc/bloc.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  FeaturedBooksCubit({required this.homeRepo}) : super(FeaturedBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchFeaturedBooks() async {
    emit(FeaturedBooksLoading());
    var results = await homeRepo.fetchFeaturedBooks();
    results.fold(
      (failure) {
        emit(FeaturedBooksFailure(errMsg: failure.toString()));
      },
      (books) {
        emit(FeaturedBooksSuccess(books: books));
      },
    );
  }
}
