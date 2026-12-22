import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';

class SuggestionBookModel extends SuggestionBookEntity{
  SuggestionBookModel({
    required super.id, required super.rank, required super.name,
    required super.pakNo, required super.unit, required super.comment, required super.date, required super.menuId});

  static DateTime _parseDate(dynamic value){
    if(value is Timestamp) return value.toDate();
    if(value is DateTime)return value;
    if(value is String) return DateTime.tryParse(value)??DateTime.now();
    return DateTime.now();
  }

  factory SuggestionBookModel.fromJson(Map<String, dynamic> json) {
    return SuggestionBookModel(
        id: json['id']?.toString()??"",
        rank: json['rank']?.toString()??"",
        name:json['name']?.toString()??"",
        pakNo: json['pakNo']?.toString()??"",
        unit: json['unit']?.toString()??"",
        comment: json['comment']?.toString()??"",
        date: _parseDate(json['date']),
        menuId: json['menuId']?.toString()??"",

    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id":id,
      "rank":rank,
      "name":name,
      "pakNo":pakNo,
      "unit":unit,
      "comment":comment,
      "date":Timestamp.fromDate(date),
      "menuId":menuId

    };
  }}