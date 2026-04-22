import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateChecker {
  // 🔥 MUST match your newest Play Store build number
  static const int latestBuildNumber = 7;

  static Future<void> checkForUpdate(BuildContext context) async {
    final packageInfo = await PackageInfo.fromPlatform();

    print("APP BUILD = ${packageInfo.buildNumber}");

    final int currentBuild = int.tryParse(packageInfo.buildNumber) ?? 0;

    if (currentBuild < latestBuildNumber) {
      _showCleanPremiumPopup(context);
    }
  }

  static void _showCleanPremiumPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.65),
      builder: (_) {
        Future.delayed(const Duration(seconds: 5), () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        });

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 26),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: const Color(0xFF1E1E22),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(.5), blurRadius: 24),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 4,
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF0C15A), Color(0xFFFFFFFF)],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Icon(
                  Icons.update_rounded,
                  size: 46,
                  color: Color(0xFFF0C15A),
                ),
                const SizedBox(height: 14),
                const Text(
                  "App Update Ready",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "A smoother & faster experience is available for you.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white60),
                ),
                const SizedBox(height: 22),
                GestureDetector(
                  onTap: () async {
                    final Uri url = Uri.parse(
                      "https://play.google.com/store/apps/details?id=com.aibeta.gold_rate_app",
                    );
                    if (await canLaunchUrl(url)) {
                      await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF0C15A), Color(0xFFFFFFFF)],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "Update Now",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
