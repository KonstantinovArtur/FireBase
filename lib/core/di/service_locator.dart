import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/firebase_auth_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/auth_state_changes.dart';
import '../../features/auth/domain/usecases/sign_in.dart';
import '../../features/auth/domain/usecases/sign_out.dart';
import '../../features/auth/domain/usecases/sign_up.dart';

import '../../features/shopping/data/datasources/firestore_shopping_datasource.dart';
import '../../features/shopping/data/repositories/shopping_repository_impl.dart';
import '../../features/shopping/domain/repositories/shopping_repository.dart';
import '../../features/shopping/domain/usecases/add_item.dart';
import '../../features/shopping/domain/usecases/delete_item.dart';
import '../../features/shopping/domain/usecases/toggle_bought.dart';
import '../../features/shopping/domain/usecases/watch_items.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/shopping/presentation/cubit/shopping_cubit.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // Data sources
  sl.registerLazySingleton(() => FirebaseAuthDataSource(sl<FirebaseAuth>()));
  sl.registerLazySingleton(() => FirestoreShoppingDataSource(sl<FirebaseFirestore>()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<ShoppingRepository>(() => ShoppingRepositoryImpl(sl()));

  // Use cases - Auth
  sl.registerLazySingleton(() => SignIn(sl()));
  sl.registerLazySingleton(() => SignUp(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => AuthStateChanges(sl()));

  // Use cases - Shopping
  sl.registerLazySingleton(() => AddItem(sl()));
  sl.registerLazySingleton(() => DeleteItem(sl()));
  sl.registerLazySingleton(() => ToggleBought(sl()));
  sl.registerLazySingleton(() => WatchItems(sl()));

  // Cubits (factory — новые экземпляры)
  sl.registerFactory(() => AuthCubit(
        authStateChanges: sl(),
        signIn: sl(),
        signUp: sl(),
        signOut: sl(),
      ));

  sl.registerFactory(() => ShoppingCubit(
        watchItems: sl(),
        addItem: sl(),
        toggleBought: sl(),
        deleteItem: sl(),
      ));
}
