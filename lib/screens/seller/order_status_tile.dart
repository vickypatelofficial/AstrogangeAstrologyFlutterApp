import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class CustomListTileCard extends StatelessWidget {
  final IconData leadingIcon;
  final String title;
  final String trailingCount;
  final Color color;
   final VoidCallback onTap;

  CustomListTileCard({
    required this.leadingIcon,
    required this.title,
    required this.trailingCount, required this.color, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListTile(
        onTap: onTap,
        tileColor: Colors.white,
        leading: Icon(
          leadingIcon,
          size: 40,
          color:  color,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Container(
        padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
          color: color,
            shape: BoxShape.circle
          ),
          child: Text(
            trailingCount,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white, // Adjust color as needed
            ),
          ),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 10),
      ),
    );
  }
}
