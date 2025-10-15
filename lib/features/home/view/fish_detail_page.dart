import 'package:fin_meats/core/utils/size_configs.dart';
import 'package:fin_meats/features/home/Blocs/address_bloc/address_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FishDetailPage extends StatelessWidget {
  const FishDetailPage({
    super.key,
    required this.imageUrl,
    required this.starCount,
    required this.price,
    required this.fishName,
    required this.weight,
  });
  final String imageUrl;
  final double starCount;
  final String price;
  final String fishName;
  final String weight;

  @override
  Widget build(BuildContext context) {
    void showLocationBottomSheet() {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (context) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: DeliveryLocationBottomSheet(
              onConfirm: (address, city, pincode) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Item will be delivered to $address, $city - $pincode",
                    ),
                  ),
                );
              },
              onAddNewAddress: () {
                // Navigator.pop(context);
                Navigator.pushNamed(context, '/addAddress');
              },
            ),
          );
        },
      );
    }

    SizeConfig.init(context);
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            Image.network(
              imageUrl,
              height: SizeConfig.screenHeight / 2,
              fit: BoxFit.fill,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        fishName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        weight,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Rs:',
                              style: TextTheme.of(context).bodyLarge,
                            ),
                            TextSpan(text: price),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          5,
                          (star) => Icon(
                            Icons.star,
                            size: 16,
                            color: star.toDouble() < starCount.toDouble()
                                ? Colors.amber
                                : Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.remove_circle,
                    color: Colors.red,
                    size: 32,
                  ),
                ),
                Text(
                  '1',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.green,
                    size: 32,
                  ),
                ),
              ],
            ),
            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  showLocationBottomSheet();
                },
                child: const Text(
                  "Buy Now",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DeliveryLocationBottomSheet extends StatefulWidget {
  final Function(String address, String city, String pincode) onConfirm;
  final VoidCallback onAddNewAddress;

  const DeliveryLocationBottomSheet({
    super.key,
    required this.onConfirm,
    required this.onAddNewAddress,
  });

  @override
  State<DeliveryLocationBottomSheet> createState() =>
      _DeliveryLocationBottomSheetState();
}

class _DeliveryLocationBottomSheetState
    extends State<DeliveryLocationBottomSheet> {
  int? selectedIndex;
  @override
  void initState() {
    super.initState();
    print('detail page init state');
    context.read<AddressBloc>().add(GetUserAddressEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: BlocBuilder<AddressBloc, AddressState>(
        builder: (context, state) {
          if (state is AddressLoading) {
            return Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: CircularProgressIndicator(),
            );
          } else if (state is AddressLoaded) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Select Delivery Location",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: state.addressData.data.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Card(
                          color: selectedIndex == index
                              ? Colors.green[50]
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: selectedIndex == index
                                  ? Colors.green
                                  : Colors.grey.shade300,
                            ),
                          ),
                          child: ListTile(
                            title: Text(state.addressData.data[index].address),
                            subtitle: Text(
                              "${state.addressData.data[index].city}, ${state.addressData.data[index].pincode}",
                            ),
                            trailing: selectedIndex == index
                                ? const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  )
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // Add new address button-----------
                TextButton.icon(
                  onPressed: widget.onAddNewAddress,
                  icon: const Icon(Icons.add_location_alt),
                  label: const Text("Add New Address"),
                ),

                const SizedBox(height: 20),

                // Confirm button-----------
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: selectedIndex != null
                      ? () {
                          var selected = state.addressData.data[selectedIndex!];
                          widget.onConfirm(
                            selected.address,
                            selected.city,
                            selected.pincode,
                          );
                          Navigator.pop(context);
                        }
                      : null,
                  child: const Text("Confirm Delivery Address"),
                ),
              ],
            );
          } else {
            return Center(child: Text('Something went wrong'));
          }
        },
      ),
    );
  }
}
