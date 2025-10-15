import 'package:fin_meats/features/home/Blocs/address_bloc/address_bloc.dart';
import 'package:fin_meats/features/home/Blocs/home_bloc/home_bloc.dart';
import 'package:fin_meats/features/home/Blocs/home_bloc/home_event.dart';
import 'package:fin_meats/features/home/Blocs/home_bloc/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddAddressPage extends StatefulWidget {
  const AddAddressPage({super.key});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(GetUserData());
  }

  @override
  Widget build(BuildContext context) {
    final addressCtrl = TextEditingController();
    final cityCtrl = TextEditingController();
    final stateCtrl = TextEditingController();
    final countryCtrl = TextEditingController();
    final pincodeCtrl = TextEditingController();
    final userIdCtrl = TextEditingController(text: '1');
    final mobileCtrl = TextEditingController();
    var uid;
    return Scaffold(
      appBar: AppBar(title: const Text('Add Address')),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is UserDataLoaded) {
            uid = state.user.data.id;
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: addressCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Address',
                        // hintText: '123 Street',
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: cityCtrl,
                      decoration: const InputDecoration(labelText: 'City'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: stateCtrl,
                      decoration: const InputDecoration(labelText: 'State'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: countryCtrl,
                      decoration: const InputDecoration(labelText: 'Country'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: pincodeCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Pincode',
                        hintText: '123456',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: mobileCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Mobile',
                        hintText: '10-digit number',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: userIdCtrl,
                      keyboardType: TextInputType.number,
                
                      enabled: true,
                    ),

                    Text(state.user.data.id.toString()),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: Text('Something went wrong'));
          }
        },
      ),

      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: SizedBox(
          height: 48,
          child: FilledButton(
            onPressed: () {
              context.read<AddressBloc>().add(
                CreateUserAddressEvent(
                  address: addressCtrl.text,
                  city: cityCtrl.text,
                  state: stateCtrl.text,
                  country: countryCtrl.text,
                  pincode: pincodeCtrl.text,
                  userid: uid.toString(),
                  mobile: mobileCtrl.text,
                ),
              );

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Save button tapped')),
              );
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ),
      ),
    );
  }
}
