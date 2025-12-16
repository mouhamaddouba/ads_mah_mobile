import 'package:flutter/material.dart';

class AppSkeletonizerPlaceholderWidget extends StatelessWidget {
  final double width;
  final double height;

  const AppSkeletonizerPlaceholderWidget({
    super.key,
    required this.width,
    required this.height,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width: width,
      height: height,
      color: Colors.red,
    );
  }
}