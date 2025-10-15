import 'package:fin_meats/features/home/Blocs/home_bloc/home_event.dart';
import 'package:fin_meats/features/home/Blocs/home_bloc/home_state.dart';
import 'package:fin_meats/features/home/data/data_sources/home_services.dart';
import 'package:fin_meats/features/home/data/models/get_user_address_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeServices _homeServices;
  HomeBloc(this._homeServices) : super(HomeInitial()) {
    on<LoadHomeData>(_getFishData);
    on<GetUserData>(_onGetUserData);
  }

  Future<void> _getFishData(LoadHomeData event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final fishData = await _homeServices.getFish();
      print('${fishData.data}--- fish data in bloc');
      emit(HomeLoaded(fishData));
    } catch (e) {
      print('$e.--- error in bloc');
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onGetUserData(
    GetUserData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final FirebaseAuth _auth = FirebaseAuth.instance;
      final user = await _homeServices.getUser(_auth.currentUser!.uid);
      print('${user.data} --- user data');
      emit(UserDataLoaded(user));
    } catch (e) {
      emit(HomeError(e.toString()));
      print('$e -- exception getuser');
    }
  }
}
