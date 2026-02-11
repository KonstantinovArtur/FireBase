import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../features/auth/data/datasources/firebase_auth_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/auth_state_changes.dart';
import '../../features/auth/domain/usecases/sign_in.dart';
import '../../features/auth/domain/usecases/sign_up.dart';
import '../../features/auth/domain/usecases/sign_out.dart';
import '../../features/auth/domain/usecases/auth_state_changes.dart';


import '../../features/shopping/data/datasources/firestore_shopping_datasource.dart';
import '../../features/shopping/data/repositories/shopping_repository_impl.dart';
import '../../features/shopping/domain/repositories/shopping_repository.dart';
import '../../features/shopping/domain/usecases/add_item.dart';
import '../../features/shopping/domain/usecases/delete_item.dart';
import '../../features/shopping/domain/usecases/toggle_bought.dart';
import '../../features/shopping/domain/usecases/watch_items.dart';

class AppDI {
  // Data sources
  late final FirebaseAuthDataSource authDs;
  late final FirestoreShoppingDataSource shoppingDs;

  // Repositories
  late final AuthRepository authRepo;
  late final ShoppingRepository shoppingRepo;

  // Use cases (Auth)
  late final SignIn signIn;
  late final SignUp signUp;
  late final SignOut signOut;
  late final AuthStateChanges authStateChanges;

  // Use cases (Shopping)
  late final AddItem addItem;
  late final DeleteItem deleteItem;
  late final ToggleBought toggleBought;
  late final WatchItems watchItems;

  AppDI() {
    authDs = FirebaseAuthDataSource(FirebaseAuth.instance);
    shoppingDs = FirestoreShoppingDataSource(FirebaseFirestore.instance);

    authRepo = AuthRepositoryImpl(authDs);
    shoppingRepo = ShoppingRepositoryImpl(shoppingDs);

    signIn = SignIn(authRepo);
    signUp = SignUp(authRepo);
    signOut = SignOut(authRepo);
    authStateChanges = AuthStateChanges(authRepo);

    addItem = AddItem(shoppingRepo);
    deleteItem = DeleteItem(shoppingRepo);
    toggleBought = ToggleBought(shoppingRepo);
    watchItems = WatchItems(shoppingRepo);
  }
}
