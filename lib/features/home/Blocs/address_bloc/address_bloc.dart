import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fin_meats/features/home/data/data_sources/home_services.dart';
import 'package:fin_meats/features/home/data/models/get_user_address_model.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final HomeServices _homeServices = HomeServices();
  AddressBloc() : super(AddressInitial()) {
    on<GetUserAddressEvent>(_onGetUserAddress);
    on<CreateUserAddressEvent>(_onCreateAddress);
  }
  Future<void> _onGetUserAddress(
    GetUserAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    emit(AddressLoading());
    try {
      final userAddress = await _homeServices.getUserAddress('3');
      print('${userAddress.data} --- user address');

      emit(AddressLoaded(userAddress));
    } catch (e) {
      emit(AddressError(e.toString()));
      print('$e -- exception user address');
    }
  }

  Future<void> _onCreateAddress(
    CreateUserAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    emit(AddressLoading());
    try {
      print('entered');
      await _homeServices.createAddress(
        event.address,
        event.city,
        event.state,
        event.country,
        event.pincode,
        event.userid,
        event.mobile,
      );
      emit(AddressCreatedState());
    } catch (e) {
      print('$e catcj error in bloc');
      emit(AddressError(e.toString()));
    }
  }
}
