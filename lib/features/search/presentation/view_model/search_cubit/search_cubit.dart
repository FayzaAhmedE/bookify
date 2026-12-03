import 'package:bloc/bloc.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/search/model/repos/search_repo.dart';
import 'package:equatable/equatable.dart';

part 'search_cubit_state.dart';

class SearchCubit extends Cubit<SearchCubitState> {
  SearchCubit(this.searchRepo) : super(SearchInitial());

  final SearchRepo searchRepo;

  Future<void> searchBooks(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      emit(SearchInitial());
      return;
    }

    if (isClosed) return;
    emit(SearchLoading());

    final results = await searchRepo.searchBooks(query: trimmed);

    results.fold(
      (failure) {
        if (isClosed) return;
        emit(SearchFailure(errMsg: failure.errMsg));
      },
      (books) {
        if (books.isEmpty) {
          if (isClosed) return;
          emit(SearchEmpty(queryOrCategory: trimmed));
        } else {
          if (isClosed) return;
          emit(SearchSuccess(books: books, activeLabel: trimmed));
        }
      },
    );
  }

  void clearSearch() {
    emit(SearchInitial());
  }
}
