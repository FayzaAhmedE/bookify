import 'package:bloc/bloc.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksState> {
  NewestBooksCubit({required this.homeRepo}) : super(NewestBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchNewestBooks() async {
    if (isClosed) return;
    emit(NewestBooksLoading());
    var result = await homeRepo.fetchNewestBooks();
    result.fold(
      (failure) {
        if (isClosed) return;
        emit(NewestBooksFailure(errMsg: failure.errMsg));
      },
      (books) {
        if (isClosed) return;
        emit(NewestBooksSuccess(books: books));
      },
    );
  }
}
