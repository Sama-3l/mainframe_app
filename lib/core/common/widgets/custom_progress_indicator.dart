import 'package:flutter/material.dart';
import 'package:mainframe_app/core/constants/theme.dart';

class CustomProgressIndicator extends StatelessWidget {
  const CustomProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      width: 24,
      child: CircularProgressIndicator.adaptive(
        backgroundColor: ColorsConstants.green,
        strokeWidth: 2,
      ),
    );
  }
}
