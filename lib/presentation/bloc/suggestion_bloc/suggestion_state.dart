import 'package:equatable/equatable.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';

enum AppStatus{initial, loading, success, fail}
 class SuggestionState extends Equatable {
  final AppStatus status;
  final List<SuggestionBookEntity> suggestions;
  final String message;
  final String? deleteSuggestion;

  SuggestionState({this.status=AppStatus.initial,  this.suggestions=const[],
     this.message="",  this.deleteSuggestion});

  SuggestionState copyWith({AppStatus? status,List<SuggestionBookEntity>? suggestions,String? message,
  String? deleteSuggestion}){
    return SuggestionState(
        message: message??this.message,
        deleteSuggestion: deleteSuggestion??this.deleteSuggestion,
        suggestions: suggestions??this.suggestions,
      status: status??this.status
    );
  }
  @override
  List<Object?> get props => [status,suggestions,message,deleteSuggestion];
}

