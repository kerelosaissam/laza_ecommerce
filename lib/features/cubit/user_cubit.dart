import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/DB/firebase/Usersmodel.dart';

// User States
abstract class UserState {}

class UserInitial extends UserState {}

class UserLoaded extends UserState {
  final AppUser user;
  UserLoaded(this.user);
}

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  void loadUser(AppUser user) {
    emit(UserLoaded(user));
  }

  void clearUser() {
    emit(UserInitial());
  }
}
