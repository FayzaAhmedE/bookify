import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failuer, List<BookModel>>> fetchNewestBooks();

  Future<Either<Failuer, List<BookModel>>> fetchFeaturedBooks();
}
