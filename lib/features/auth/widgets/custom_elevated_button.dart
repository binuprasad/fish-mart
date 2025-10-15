import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.onPress,
    required this.buttonName,
  });
  final void Function()? onPress;
  final String buttonName;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPress,

      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Colors.white,

        padding: EdgeInsets.symmetric(
          horizontal: 100,
          vertical: 10,
        ),
        textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
      child: Text(
        buttonName,
        style: TextStyle(fontSize: 16, color: Colors.black),
      ),
    );
  }
}
