import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:mess_managament/domain/suggestion_book/usecase/add_suggestion_use_case.dart';
import 'package:mess_managament/domain/suggestion_book/usecase/get_suggestion_use_case.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_event.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_state.dart';

import '../../../domain/suggestion_book/usecase/remove_suggestion_use_case.dart';
import '../../../service_locator.dart';


class SuggestionBloc extends Bloc<SuggestionEvent, SuggestionState> {
  SuggestionBloc() : super(SuggestionState()) {
    on<GetSuggestionEvent>(_getSuggestionEvent);
    on<AddSuggestionEvent>(_addSuggestionEvent);
    on<RemoveSuggestionEvent>(_removeSuggestionEvent);
  }

  FutureOr<void> _getSuggestionEvent(GetSuggestionEvent event,
      Emitter<SuggestionState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));

    var returnData = await sl<GetSuggestionUseCase>().call(params: event.menuId);
    returnData.fold((error) {
      emit(state.copyWith(message: "Try Again $error",status: AppStatus.fail));
    }, (data) {
      emit(state.copyWith(status: AppStatus.success,
          message: "Fetching Suggestions",
          suggestions: data));
    });
  }


  FutureOr<void> _addSuggestionEvent(AddSuggestionEvent event,
      Emitter<SuggestionState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));
    var returnData=await sl<AddSuggestionUseCase>().call(params: event.suggestionBookEntity);
    returnData.fold((error){
      emit(state.copyWith(message: "Failed to add Suggestion, try Again",status: AppStatus.fail));
    }, (data){
      emit(state.copyWith(message: "Suggestion added successfully",status: AppStatus.success));

    });
  }


  FutureOr<void> _removeSuggestionEvent(RemoveSuggestionEvent event,
      Emitter<SuggestionState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));
    var returnData = await sl<RemoveSuggestionUseCase>().call(params: event.id);
    returnData.fold((error) {
      emit(state.copyWith(message: "Failed to remove Suggestion, try Again",
          status: AppStatus.fail));
    }, (data) {
      final updatedList = state.suggestions
          .where((item) => item.id != event.id)
          .toList();
      emit(state.copyWith(message: "Suggestion removed successfully",
          status: AppStatus.success,
      suggestions: updatedList));
    });
  }
}