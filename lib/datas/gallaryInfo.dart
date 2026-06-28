import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

// Step 1: Define the model class
class GallaryModal {
  final String title;
  final String imageUrl;

  GallaryModal({
    required this.title,
    required this.imageUrl,
  });
}

// Step 2: Create instances of the model class with dummy data
List<GallaryModal> dummyData = [
  GallaryModal(
    title: "Photo Gallery",
    imageUrl: "assets/images/photoGallery.jpeg",
  ),
  GallaryModal(
    title: "Video Gallery",
    imageUrl: "assets/images/videoGallery.jpeg",
  ),
  GallaryModal(
    title: "Mandal Chakra",
    imageUrl: "assets/images/mandalChakra.jpeg",
  ),
];
