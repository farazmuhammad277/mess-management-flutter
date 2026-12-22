import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/suggestion_book/model/suggestion_book_model.dart';

import '../../../domain/suggestion_book/entity/suggestion_book_entity.dart';

abstract class SuggestionBookFirebaseServices {
  Future<Either<String,List<SuggestionBookEntity>>> getSuggestion(String menuId);
  Future<Either<String,void>> addSuggestion(SuggestionBookEntity suggestion);
  Future<Either<String,void>> deleteSuggestion(String id);
}
class SuggestionBookFirebaseServicesImpl extends SuggestionBookFirebaseServices{
  @override
  Future<Either<String, void>> addSuggestion(SuggestionBookEntity suggestion) async{
    try{
      final suggestionBookModel=SuggestionBookModel(
          id: suggestion.id,
          menuId: suggestion.menuId,
          rank:suggestion.rank,
          name:suggestion.name,
          pakNo:suggestion.pakNo,
          unit:suggestion.unit,
          comment: suggestion.comment,
          date: suggestion.date);
      await FirebaseFirestore.instance.collection("suggestions").doc(suggestion.id).set(suggestionBookModel.toJson());
      return Right(null);
    }catch(e){
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteSuggestion(String id) async{
    try{
      await FirebaseFirestore.instance.collection("suggestions").doc(id).delete();
return Right(null);
    }catch(e){
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<SuggestionBookEntity>>> getSuggestion(String menuId)async {
    try{
   final snapshot= await FirebaseFirestore.instance.collection("suggestions").where("menuId",isEqualTo: menuId).get();
    final suggestions=snapshot.docs.map((doc)=>SuggestionBookModel.fromJson(doc.data())).toList();
    return Right(suggestions);
    }catch(e){
      return Left(e.toString());
    }
  }
}