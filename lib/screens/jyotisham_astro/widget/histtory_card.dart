import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import 'package:sjdvs/screens/jyotisham_astro/kundli/kundli_tab_screen.dart';
import 'package:sjdvs/screens/jyotisham_astro/matching/matching_tab_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/common_mehtods.dart';

import '../model/data/vedic_data.dart';

class KundliCard extends StatelessWidget {
  final String name;
  final String dob;
  final String tob;
  final String latitude;
  final String longitude;
  final String place;
  final VoidCallback onDelete;

  const KundliCard({
    Key? key,
    required this.name,
    required this.dob,
    required this.tob,
    required this.latitude,
    required this.longitude,
    required this.place,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        tileColor: Colors.white,
        onTap: () {
          final convertedTob = CommonMethods().convertTimeInputVedic(tob);

          final data = {
            'name': name,
            'dob': dob,
            'tob': convertedTob,
            'timezone': '5.5',
            'latitude': latitude,
            'longitude': longitude,
            'place': place,
            'langCode': 'en',
          };

          print("===tob=data==${tob}==");

          print("===88 =data==${data}==");
          final kundliData = KundliData(
            name,
            dob,
            convertedTob,
            '5.5',
            latitude,
            longitude,
            place,
            'en',
          );

          Get.off(KundliTabScreen(), arguments: kundliData); // ✅ Pass object
        },
        trailing: IconButton(onPressed: onDelete, icon: Icon(Icons.close)),
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: AppColors.backgroundColor,
          backgroundImage: const AssetImage("assets/images/logo.png"),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today,
                      size: 14, color: Colors.grey),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      dob,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 14, color: Colors.grey),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      tob,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.place, size: 14, color: Colors.grey),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      place,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}

class KundliMatchingCard extends StatelessWidget {
  final String boyName;
  final String boyDob;
  final String boyTob;
  final String boyPlace;
  final String girlName;
  final String girlDob;
  final String girlTob;
  final String girlPlace;
  final VoidCallback onDelete;
  final String latitude;
  final String longitude;
  final String girllatitude;
  final String girllongitude;

  const KundliMatchingCard(
      {Key? key,
      required this.boyName,
      required this.boyDob,
      required this.boyTob,
      required this.boyPlace,
      required this.girlName,
      required this.girlDob,
      required this.girlTob,
      required this.girlPlace,
      required this.onDelete,
      required this.latitude,
      required this.longitude,
      required this.girllatitude,
      required this.girllongitude})
      : super(key: key);

  Widget _buildPersonSection(
      String title,
      String name,
      String dob,
      String tob,
      String place,
    ) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor)),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.person, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(child: Text(name, style: const TextStyle(fontSize: 14))),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(child: Text(dob, style: const TextStyle(fontSize: 14))),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.access_time, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(child: Text(tob, style: const TextStyle(fontSize: 14))),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.place, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(
                  child: Text(place, style: const TextStyle(fontSize: 14))),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        KundliMatchData data = KundliMatchData(
          boyName: boyName,
          boyDob: boyDob,
          boyTob: CommonMethods().convertTimeInputVedic(boyTob),
          boyTz: '5.5', // Time zone can be changed based on your requirements
          boyLat: latitude,
          boyLong: longitude,
          boyPlace: boyPlace,
          girlName: girlName,
          girlDob: girlDob,
          girlTob: CommonMethods().convertTimeInputVedic(girlTob),
          girlTz: '5.5', // Same for the girl
          girlLat: girllatitude,
          girlLong: girllongitude,
          girlPlace: girlPlace,
          language: 'en',
        );

        Get.off(MatchingTabScreen(), arguments: data);
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPersonSection("Boy", boyName, boyDob, boyTob, boyPlace),
              const SizedBox(width: 16),
              _buildPersonSection(
                  "Girl", girlName, girlDob, girlTob, girlPlace),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.close, color: Colors.red),
              )
            ],
          ),
        ),
      ),
    );
  }
}
