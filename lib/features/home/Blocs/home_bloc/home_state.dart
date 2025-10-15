import 'package:equatable/equatable.dart';
import 'package:fin_meats/features/home/data/models/get_fish_model.dart';
import 'package:fin_meats/features/home/data/models/get_user_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
final GetFishResponseModel fishData;

  const HomeLoaded(this.fishData);
  @override
  List<Object?> get props => [fishData];
}

class UserDataLoaded extends HomeState {
  final GetUserModel user;
  const UserDataLoaded(this.user);

  @override
  List<Object?> get props => [user];
}



class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
