import 'package:bookify/core/API/api_service.dart';
import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/search/model/repos/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepoImplementation implements SearchRepo {
  final ApiService apiService;

  SearchRepoImplementation({required this.apiService});
  @override
  Future<Either<Failure, List<BookModel>>> searchBooks({
    required String query,
  }) async {
    try {
      var data = await apiService.get(
        endpoint: '/search.json?q=${Uri.encodeQueryComponent(query)}&limit=20',
      );

      List<BookModel> books = [];

      List<dynamic> docs = data['docs'] ?? [];

      for (final item in docs) {
        if (item is Map<String, dynamic>) {
          books.add(BookModel.fromJson(item));
        }
      }
      return right(books);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
