
import 'package:equatable/equatable.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';

abstract class SuggestionEvent extends Equatable{}

class GetSuggestionEvent extends SuggestionEvent{
  final String menuId;
  GetSuggestionEvent({required this.menuId});
  @override
  List<Object?> get props => [menuId];
}

class AddSuggestionEvent extends SuggestionEvent{
  final SuggestionBookEntity suggestionBookEntity;

  AddSuggestionEvent({required this.suggestionBookEntity});

  @override
  List<Object?> get props => [suggestionBookEntity];
}

class RemoveSuggestionEvent extends SuggestionEvent{
  final String id;

  RemoveSuggestionEvent({required this.id});
  @override
  List<Object?> get props => [id];
}