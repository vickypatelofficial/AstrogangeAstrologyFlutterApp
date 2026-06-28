import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class BoldSubtitleRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color? textColor;

  const BoldSubtitleRow({
    Key? key,
    required this.title,
    required this.subtitle, this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),
          ),
          SizedBox(width: 8), // Adjust spacing as needed
          Text(
            subtitle,
            style: TextStyle(
              color: textColor??Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w400, // Light font weight
            ),
          ),
        ],
      ),
    );
  }
}
