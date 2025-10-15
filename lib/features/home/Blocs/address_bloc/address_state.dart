part of 'address_bloc.dart';

sealed class AddressState extends Equatable {
  const AddressState();

  @override
  List<Object> get props => [];
}

final class AddressInitial extends AddressState {}

final class AddressLoading extends AddressState {}

final class AddressLoaded extends AddressState {
  final GetUserAddressModel addressData;
  const AddressLoaded(this.addressData);
  @override
  List<Object> get props => [addressData];
}
final class AddressCreatedState extends AddressState{}

final class AddressError extends AddressState{
  final String error;
  const AddressError(this.error);
  @override
  List<Object> get props => [error];
}


