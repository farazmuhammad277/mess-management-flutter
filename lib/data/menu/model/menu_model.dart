import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

class MenuModel extends MenuEntity {
  MenuModel({
    required super.id,
    required super.breakfast,
    required super.lunch,
    required super.dinner,
    required super.date,
    required super.title,
    required super.days,
  });

  static List<String> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    if (value is String) {
      return value
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return [value.toString()];
  }

  static DateTime _parseDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    return DateTime.now();
  }

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json["id"]?.toString() ?? "",
      breakfast: _parseList(json["breakfast"]),
      lunch: _parseList(json["lunch"]),
      dinner: _parseList(json["dinner"]),
      date: _parseDate(json["date"]),
      title: json["title"]?.toString() ?? "",
      days: json["days"]?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "breakfast": breakfast,
      "lunch": lunch,
      "dinner": dinner,
      "date": Timestamp.fromDate(date),
      "title": title,
      "days": days,
    };
  }
}

