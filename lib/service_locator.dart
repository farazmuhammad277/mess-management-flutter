import 'package:get_it/get_it.dart';
import 'package:mess_managament/data/auth/data_source/auth_firebase_services.dart';
import 'package:mess_managament/data/auth/repository/auth_repostory_impl.dart';
import 'package:mess_managament/data/menu/data_source/menu_firebase_services.dart';
import 'package:mess_managament/data/menu/repository/menu_repository.dart';
import 'package:mess_managament/data/suggestion_book/data_source/suggestion_book_firebase_services.dart';
import 'package:mess_managament/data/suggestion_book/repository/suggestion_book_repo_impl.dart';
import 'package:mess_managament/domain/auth/repository/auth_repository.dart';
import 'package:mess_managament/domain/auth/usecase/signup_usecase.dart';
import 'package:mess_managament/domain/menu_display/usecase/delete_menu_item_usecase.dart';
import 'package:mess_managament/domain/menu_display/usecase/get_menu_detail_usecase.dart';
import 'package:mess_managament/domain/suggestion_book/repository/suggestion_book_repository.dart';
import 'package:mess_managament/domain/suggestion_book/usecase/get_suggestion_use_case.dart';

import 'domain/auth/usecase/login_usecase.dart';
import 'domain/menu_display/repository/menu_repository.dart';
import 'domain/menu_display/usecase/save_menu_detail_usecase.dart';
import 'domain/suggestion_book/usecase/add_suggestion_use_case.dart';
import 'domain/suggestion_book/usecase/remove_suggestion_use_case.dart';

final sl=GetIt.instance;

Future<void> initializedDependencies()async{
  //services
sl.registerLazySingleton<AuthFirebaseServices>(
 ()=>AuthFirebaseServicesImpl()
);


sl.registerLazySingleton<MenuFirebaseServices>(()
=>MenuFirebaseServicesImpl());

sl.registerLazySingleton<SuggestionBookFirebaseServices>(()
=>SuggestionBookFirebaseServicesImpl());


  //repositories

sl.registerLazySingleton<AuthRepository>(
        ()=>  AuthRepositoryImpl()
);
sl.registerLazySingleton<MenuRepository>(
        ()=>  MenuRepositoryImpl()
);

sl.registerLazySingleton<SuggestionBookRepository>(
        ()=>  SuggestionBookRepoImpl()
);


  //UseCases

sl.registerLazySingleton<SignupUseCase>(
        ()=>  SignupUseCase()
);

sl.registerLazySingleton<LoginUseCase>(
        () =>LoginUseCase()
);

sl.registerLazySingleton<SaveMenuDetailUseCase>(
    ()=>SaveMenuDetailUseCase()
);

sl.registerLazySingleton<GetMenuDetailUseCase>(
        ()=>GetMenuDetailUseCase()
);

sl.registerLazySingleton<DeleteMenuItemUseCase>(
        ()=>DeleteMenuItemUseCase()
);

sl.registerLazySingleton<GetSuggestionUseCase>(
        ()=>GetSuggestionUseCase()
);

sl.registerLazySingleton<AddSuggestionUseCase>(
        ()=>AddSuggestionUseCase()
);

sl.registerLazySingleton<RemoveSuggestionUseCase>(
        ()=>RemoveSuggestionUseCase()
);
}