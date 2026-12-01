import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/home/data/models/book_details/book_details.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/models/rating/rating.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks();

  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks();

  Future<Either<Failure, List<BookModel>>> fetchSimilarBooks(
    {
    required String subject,
  }
  );

  Future<Either<Failure, Rating>> fetchRatings({
    required String bookKey,
  });

  Future<Either<Failure, BookDetails>> fetchBooksDetails({
    required String bookKey,
  });
}
