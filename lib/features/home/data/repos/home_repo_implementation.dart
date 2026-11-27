import 'dart:developer';

import 'package:bookify/core/API/api_service.dart';
import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImplementation implements HomeRepo {
  final ApiService apiService;
  HomeRepoImplementation(this.apiService);

  @override
  Future<Either<Failuer, List<BookModel>>> fetchNewestBooks() async {
    try {
      var data = await apiService.get(
        endpoint: 'search.json?q=subject:fiction&limit=20',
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
  Future<Either<Failuer, List<BookModel>>> fetchFeaturedBooks() async {
    try {
      var data = await apiService.get(
        endpoint: 'subjects/finance.json?limit=20',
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
