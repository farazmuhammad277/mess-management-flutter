import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import '../../../domain/menu_display/entity/menu_entity.dart';
import '../model/menu_model.dart';

abstract class MenuFirebaseServices {
  Future<Either<String, List<MenuEntity>>> getMenuDetail();
  Future<Either<String, void>> saveMenu(MenuEntity menu);
  Future<Either<String,void>> deleteMenuItem(String menuId);

}

class MenuFirebaseServicesImpl extends MenuFirebaseServices {
  String _handleError(Object error) {
    if (error is FirebaseException) {
      switch (error.code) {
        case 'permission-denied':
          return 'Permission denied while accessing Firestore menus.';
        case 'unavailable':
          return 'Network or Firestore service is temporarily unavailable.';
        case 'not-found':
          return 'Requested menu record was not found.';
        default:
          return error.message ?? 'Firestore error (${error.code}).';
      }
    }
    return 'Unable to complete menu operation. Please check your input and try again.';
  }

  @override
  Future<Either<String, List<MenuEntity>>> getMenuDetail() async {
    try {
      final snapshot =
      await FirebaseFirestore.instance.collection("menus").get();
      final menus = snapshot.docs
          .map((doc) => MenuModel.fromJson(doc.data()))
          .toList();
      return Right(menus);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<String, void>> saveMenu(MenuEntity menu) async {
    try {
      final menuModel = MenuModel(
        id: menu.id,
        breakfast: menu.breakfast,
        lunch: menu.lunch,
        dinner: menu.dinner,
        date: menu.date,
        title: menu.title,
        days: menu.days,
      );

      await FirebaseFirestore.instance
          .collection("menus")
          .doc(menu.id)
          .set(menuModel.toJson());

      return const Right(null);
    } catch (e) {
      debugPrint('SAVE_MENU_ERROR: $e');
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<String, void>> deleteMenuItem(String menuId) async{
    try {
      await FirebaseFirestore.instance.collection("menus").doc(menuId).delete();
      return Right(null);
    }
    catch(e){
      debugPrint('DELETE_MENU_ERROR: $e');
      return Left(_handleError(e));
      
    }
  }
}