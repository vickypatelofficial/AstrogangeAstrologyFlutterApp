import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

// Step 1: Define the model class
class BhaktiSangrahModal {
  final String title;
  final String imageUrl;

  BhaktiSangrahModal({
    required this.title,
    required this.imageUrl,
  });
}

// Step 2: Create instances of the model class with dummy data
List<BhaktiSangrahModal> bhaktiSangrahData = [
  BhaktiSangrahModal(
    title: "Sangrah",
    imageUrl: "assets/images/sangrah.jpeg",
  ),
  BhaktiSangrahModal(
    title: "Yoga",
    imageUrl: "assets/images/yoga.jpeg",
  ),
  BhaktiSangrahModal(
    title: "Mandal Chakra",
    imageUrl: "assets/images/mandalChakra.jpeg",
  ),
];
