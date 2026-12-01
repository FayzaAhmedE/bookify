part of 'search_cubit.dart';


sealed class SearchCubitState extends Equatable {
  const SearchCubitState();

  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchCubitState {}

final class SearchLoading extends SearchCubitState {}

final class SearchEmpty extends SearchCubitState {
  final String? queryOrCategory;

  const SearchEmpty({this.queryOrCategory});

  @override
  List<Object?> get props => [queryOrCategory];
}

final class SearchSuccess extends SearchCubitState {
  final List<BookModel> books;
  final String? activeLabel;

  const SearchSuccess({
    required this.books,
    this.activeLabel,
  });

  @override
  List<Object?> get props => [books, activeLabel];
}

final class SearchFailure extends SearchCubitState {
  final String errMsg;

  const SearchFailure({required this.errMsg});

  @override
  List<Object?> get props => [errMsg];
}