import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mess_managament/data/auth/model/user_creation_req.dart';
import 'package:mess_managament/data/auth/model/user_login_req.dart';
import 'package:mess_managament/domain/auth/usecase/signup_usecase.dart';
import 'package:mess_managament/service_locator.dart';

import '../../../domain/auth/usecase/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  AuthBloc() : super( AuthState()) {
    on<SignUpEvent>(_signUp);
    on<LogInEvent>(_logIn);
    on<LoadUserRoleEvent>(_loadUserRole);
    on<SignOutEvent>(_signOut);
  }

  FutureOr<void> _signUp(
      SignUpEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(state.copyWith(status: AppStatus.loading));
    UserCreation userCreation = UserCreation(
      rank: event.rank,
      name: event.name,
      pakNo: event.pakNo,
      password: event.password,
      role: event.role,
    );

    var returnData = await sl<SignupUseCase>().call(params: userCreation);
    returnData.fold(
          (error) {
        emit(state.copyWith(status: AppStatus.failure, message: error.toString()));
      },
          (data) {
        emit(state.copyWith(status: AppStatus.success, message: data));
      },
    );
  }

  FutureOr<void> _logIn(
      LogInEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(state.copyWith(status: AppStatus.loading));
    UserLogInReq userLogInReq = UserLogInReq(
      pakNo: event.pakNo,
      password: event.password,
    );

    var returnData = await sl<LoginUseCase>().call(params: userLogInReq);
    returnData.fold(
          (error) {
        emit(state.copyWith(status: AppStatus.failure, message: error.toString()));
      },
          (data) {
        emit(state.copyWith(status: AppStatus.success, message: data));
        add(LoadUserRoleEvent());
      },
    );
  }

  FutureOr<void> _loadUserRole(
      LoadUserRoleEvent event,
      Emitter<AuthState> emit,
      ) async {
    final uid = _firebaseAuth.currentUser?.uid;
    if (uid == null) {
      emit( AuthState(role: null));
      return;
    }

    try {
      final doc = await _firestore.collection('Users').doc(uid).get();
      final role = doc.data()?['role'] as String?;
      emit(state.copyWith(role: role));
    } catch (e) {
      emit(state.copyWith(message: e.toString()));
    }
  }

  FutureOr<void> _signOut(
      SignOutEvent event,
      Emitter<AuthState> emit,
      ) async {
    await _firebaseAuth.signOut();
    emit( AuthState());
  }
}