import 'package:dartz/dartz.dart';
import 'package:mess_managament/core/usecase/usecase.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';
import 'package:mess_managament/domain/suggestion_book/repository/suggestion_book_repository.dart';

import '../../../service_locator.dart';

class AddSuggestionUseCase extends UseCase<Either<String,void>,SuggestionBookEntity>{
  @override
  Future<Either<String,void>> call({SuggestionBookEntity? params}) async{
    if(params==null){
      return Left("Suggestion Cannot be Null");
    }

    return sl<SuggestionBookRepository>().addSuggestion(params);
  }
}