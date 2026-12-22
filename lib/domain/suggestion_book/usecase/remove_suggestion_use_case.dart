import 'package:dartz/dartz.dart';
import 'package:mess_managament/core/usecase/usecase.dart';

import '../../../service_locator.dart';
import '../repository/suggestion_book_repository.dart';

class RemoveSuggestionUseCase extends UseCase<Either<String,void>,String>{
  @override
  Future<Either<String, void>> call({String? params}) async{
    if(params==null){
      return Left("Suggestion Cannot be Null");
    }
return sl<SuggestionBookRepository>().deleteSuggestion(params);
  }
}