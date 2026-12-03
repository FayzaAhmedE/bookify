import 'package:bookify/core/API/api_service.dart';
import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/home/data/models/book_details/book_details.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/models/rating/rating.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImplementation implements HomeRepo {
  final ApiService apiService;
  HomeRepoImplementation(this.apiService);

  @override
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks() async {
    try {
      var data = await apiService.get(
        endpoint: '/search.json?q=programming&limit=20',
      );

      List<BookModel> books = [];

      final List<dynamic> docs = data['docs'] ?? [];
      for (final item in docs) {
        if (item is Map<String, dynamic>) {
          books.add(BookModel.fromJson(item));
        }
      }
      return right(books);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks() async {
    try {
      var data = await apiService.get(
        endpoint: '/subjects/Wealth.json?limit=20',
      );

      List<BookModel> books = [];

      final List<dynamic> works = data['works'] ?? [];
      for (final item in works) {
        if (item is Map<String, dynamic>) {
          books.add(BookModel.fromSubjectJson(item));
        }
      }
      return right(books);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Rating>> fetchRatings({
    required String bookKey,
  }) async {
    try {
      var data = await apiService.get(endpoint: '$bookKey/ratings.json');
      return right(Rating.fromJson(data));
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BookDetails>> fetchBooksDetails({
    required String bookKey,
  }) async {
    try {
      var data = await apiService.get(endpoint: '$bookKey.json');
      return right(BookDetails.fromJson(data));
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      } else {
        return left(ServerFailure(e.toString()));
      }
    } catch (e) {
        return left(ServerFailure(e.toString()));
    }
  }

@override
Future<Either<Failure, List<BookModel>>> fetchSimilarBooks({
  required String subject,
}) async {
  try {
    final formattedSubject = Uri.encodeComponent(
      subject.trim().toLowerCase().replaceAll(' ', '_'),
    );

    var data = await apiService.get(
      endpoint: '/subjects/$formattedSubject.json?limit=20',
    );

    List<BookModel> books = [];
    final List<dynamic> works = data['works'] ?? [];

    for (final item in works) {
      if (item is Map<String, dynamic>) {
        books.add(BookModel.fromSubjectJson(item));
      }
    }

    return right(books);
  } on Exception catch (e) {
    if (e is DioException) {
      return left(ServerFailure.fromDioException(e));
    }
    return left(ServerFailure(e.toString()));
  } catch (e) {
    return left(ServerFailure(e.toString()));
  }
}
}
