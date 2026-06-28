import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateChecker {
  static Future<bool> checkForUpdateOnly(BuildContext context) async {
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;

      await remoteConfig.fetchAndActivate();

      final latestVersion = remoteConfig.getString('latest_version');

      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;

      print("===latestVersion==="+latestVersion);
    

      if (_isUpdateAvailable(currentVersion, latestVersion)) {
        _showUpdateDialog(context);
        return false; // Don't continue
      }

      return true; // Safe to proceed
    } catch (e) {
      print('Update check failed: $e');
      return true; // Allow continuation even if check fails
    }
  }

  static bool _isUpdateAvailable(String current, String latest) {
    List<int> currentParts = current.split('.').map(int.parse).toList();
    List<int> latestParts = latest.split('.').map(int.parse).toList();

    for (int i = 0; i < latestParts.length; i++) {
      if (i >= currentParts.length || latestParts[i] > currentParts[i]) {
        return true;
      } else if (latestParts[i] < currentParts[i]) {
        return false;
      }
    }
    return false;
  }

  static void _showUpdateDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text("Update Available"),
        content: Text("Please update the app to continue."),
        actions: [
          TextButton(
            onPressed: () {
              // Redirect to Play Store or custom link
              launch(
                  "https://play.google.com/store/apps/details?id=astrosane.com");
            },
            child: Text("Update Now"),
          ),
        ],
      ),
    );
  }
}
