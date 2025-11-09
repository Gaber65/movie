import 'package:movie/core/error/exception.dart';
import 'package:movie/core/error/failure.dart';
import 'package:movie/movies/data/datasource/movie_remote_data_source.dart';
import 'package:movie/movies/domain/entities/movie.dart';
import 'package:movie/movies/domain/entities/movie_detail.dart';
import 'package:movie/movies/domain/entities/recommendation.dart';
import 'package:movie/movies/domain/repository/base_movies_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:movie/movies/domain/usecase/get_movie_detail_usecase.dart';
import 'package:movie/movies/domain/usecase/get_recommendation_movie_usecase.dart';

class MovieRepository extends BaseMovieRepository {
  final BaseMovieRemoteDataSource baseMovieRemoteDataSource;

  MovieRepository(
    this.baseMovieRemoteDataSource,
  );
  @override
  Future<Either<Failure, List<Movie>>> getNowPlayingMovies() async {
    final result =
        await baseMovieRemoteDataSource.getNowPlayingMovieRemoteDataSource();
    try {
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getPopularMovies() async {
    final result =
        await baseMovieRemoteDataSource.getPopularMovieRemoteDataSource();
    try {
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getTopRatedMovies() async {
    final result =
        await baseMovieRemoteDataSource.getTopRatedMovieRemoteDataSource();
    try {
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, MovieDetail>> getMovieDetail(MovieDetailParameters parameters)async {
    final result =
        await baseMovieRemoteDataSource.getMovieDetailRemoteDataSource(parameters);
    try {
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<Recommendation>>> getMovieRecommendation(RecommendationParameters parameters) async{
    final result =
        await baseMovieRemoteDataSource.getRecommendationMovieRemoteDataSource(parameters);
    try {
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMessage));
    }
  }


}
