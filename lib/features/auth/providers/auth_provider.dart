import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../repository/auth_repository.dart';

final authRepositoryProvider =
Provider<AuthRepository>((ref){

  return AuthRepository();

});


final authStateProvider =
StreamProvider<User?>((ref){

  return ref
      .watch(authRepositoryProvider)
      .authStateChanges();

});


final authControllerProvider =
StateNotifierProvider<AuthController, AsyncValue<void>>((ref){

  return AuthController(
    ref.watch(authRepositoryProvider),
  );

});


class AuthController
    extends StateNotifier<AsyncValue<void>>{


  final AuthRepository repository;


  AuthController(this.repository)
      :super(const AsyncData(null));



  Future<void> login(
      String email,
      String password
      ) async {

    state = const AsyncLoading();


    try{

      await repository.login(email,password);

      state = const AsyncData(null);

    }

    catch(e,st){

      state = AsyncError(e,st);

    }

  }



  Future<void> register(
      String email,
      String password
      ) async {


    state = const AsyncLoading();


    try{

      await repository.register(email,password);

      state = const AsyncData(null);

    }

    catch(e,st){

      state = AsyncError(e,st);

    }

  }



  Future<void> logout() async {

    await repository.logout();

  }



}