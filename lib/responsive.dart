import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';

class Check extends StatelessWidget {
  final Widget mobile;
  final Widget desktop;

  const Check({super.key, required this.mobile, required this.desktop});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, Constraints) {
        if (Constraints.maxWidth < 600) {
          return mobile;
        } else {
          return desktop;
        }
      },
    );
  }
}
