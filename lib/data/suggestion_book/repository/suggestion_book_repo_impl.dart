import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/suggestion_book/data_source/suggestion_book_firebase_services.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';
import 'package:mess_managament/domain/suggestion_book/repository/suggestion_book_repository.dart';

import '../../../service_locator.dart';

class SuggestionBookRepoImpl extends SuggestionBookRepository{
  @override
  Future<Either<String, void>> addSuggestion(SuggestionBookEntity suggestion) {
    return sl<SuggestionBookFirebaseServices>().addSuggestion(suggestion);
  }

  @override
  Future<Either<String, void>> deleteSuggestion(String id) {
return sl<SuggestionBookFirebaseServices>().deleteSuggestion(id);
  }

  @override
  Future<Either<String, List<SuggestionBookEntity>>> getSuggestion(String menuId) {
return sl<SuggestionBookFirebaseServices>().getSuggestion(menuId);  }
}