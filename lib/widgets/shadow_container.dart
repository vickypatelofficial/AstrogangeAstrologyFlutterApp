import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class ShadowContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final Color backgroundColor;
  final double shadowBlurRadius;
  final Color shadowColor;

  const ShadowContainer({
    Key? key,
    required this.child,
    this.borderRadius = 8.0,
    this.backgroundColor = Colors.white,
    this.shadowBlurRadius = 8.0,
    this.shadowColor = Colors.black26,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 4,
      shape: OutlineInputBorder(
        borderSide: BorderSide(color: backgroundColor),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Container(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          // boxShadow: [
          //   BoxShadow(
          //     color: shadowColor,
          //     blurRadius: shadowBlurRadius,
          //     offset: Offset(0, 2), // Adjust the shadow offset as needed
          //   ),
          // ],
        ),
        child: child,
      ),
    );
  }
}
