import 'package:dartz/dartz.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';

abstract class SuggestionBookRepository {
  Future<Either<String,List<SuggestionBookEntity>>> getSuggestion(String menuId);
  Future<Either<String,void>> addSuggestion(SuggestionBookEntity suggestion);
  Future<Either<String,void>> deleteSuggestion(String id);
}