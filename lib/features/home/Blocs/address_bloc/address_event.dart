part of 'address_bloc.dart';

sealed class AddressEvent extends Equatable {
  const AddressEvent();

  @override
  List<Object> get props => [];
}

class GetUserAddressEvent extends AddressEvent {}

class CreateUserAddressEvent extends AddressEvent {
  final String address;
  final String city;
  final String state;
  final String country;
  final String pincode;
  final String userid;
  final String mobile;

  const CreateUserAddressEvent(
   {required this.address,
   required this.city,
   required this.state,
   required this.country,
   required this.pincode,
   required this.userid,
   required this.mobile,}
  );

  @override
  List<Object> get props => [address, city, state, country, pincode, userid, mobile];
}
