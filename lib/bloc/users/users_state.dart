import 'package:equatable/equatable.dart';

import '../../data/models/user_model.dart';

abstract class UsersState extends Equatable {
  const UsersState();

  @override
  List<Object?> get props => [];
}

class UsersInitial extends UsersState {}

class UsersLoading extends UsersState {}

class UsersLoaded extends UsersState {
  const UsersLoaded(this.users);

  final List<UserModel> users;

  @override
  List<Object?> get props => [users];
}

class UsersError extends UsersState {
  const UsersError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}


