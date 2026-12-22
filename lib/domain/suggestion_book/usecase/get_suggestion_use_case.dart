import 'package:dartz/dartz.dart';
import 'package:mess_managament/core/usecase/usecase.dart';
import 'package:mess_managament/domain/suggestion_book/repository/suggestion_book_repository.dart';

import '../../../service_locator.dart';
import '../entity/suggestion_book_entity.dart';

class GetSuggestionUseCase extends UseCase<Either<String,List<SuggestionBookEntity>>,String> {
  @override
  Future<Either<String,List<SuggestionBookEntity>>> call({String? params}) async {

   return sl<SuggestionBookRepository>().getSuggestion(params!);
  }



}