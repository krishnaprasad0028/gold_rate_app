// import 'package:flutter/rendering.dart';
// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:share_plus/share_plus.dart';
// import '../widgets/share_price_card.dart';

// class ShareService {
//   static Future<void> share() async {
//     try {
//       final boundary = SharePriceCard.repaintKey.currentContext!
//           .findRenderObject() as RenderRepaintBoundary;

//       final image = await boundary.toImage(pixelRatio: 3);

//       final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

//       final bytes = byteData!.buffer.asUint8List();

//       final dir = await getTemporaryDirectory();
//       final file = File('${dir.path}/gold_price.png');

//       await file.writeAsBytes(bytes);

//       const link =
//           "https://play.google.com/store/apps/details?id=com.aibeta.gold_rate_app";

//       await Share.shareXFiles(
//         [XFile(file.path)],
//         text: "Today's Kerala Gold Rate 💛\nDownload App:\n$link",
//       );
//     } catch (e) {
//       debugPrint("Share failed: $e");
//     }
//   }
// }
import 'package:flutter/rendering.dart';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ShareService {
  static Future<void> share({
    required GlobalKey repaintKey,
  }) async {
    try {
      // wait for UI to render properly
      await Future.delayed(const Duration(milliseconds: 150));

      final boundary = repaintKey.currentContext!.findRenderObject()
          as RenderRepaintBoundary;

      final image = await boundary.toImage(pixelRatio: 4);

      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      final bytes = byteData!.buffer.asUint8List();

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/gold_price.png');

      await file.writeAsBytes(bytes);

      const link =
          "https://play.google.com/store/apps/details?id=com.aibeta.gold_rate_app";

      await Share.shareXFiles(
        [XFile(file.path)],
        text: "💰 ഇന്നത്തെ സ്വർണ്ണവും വെള്ളിയും വില അറിയണോ? 👀\n\n"
            "കേരളത്തിലെ ലൈവ് ഗോൾഡ് റേറ്റ് ഇപ്പോൾ പരിശോധിക്കൂ 📊\n\n"
            "📲 ആപ്പ് ഡൗൺലോഡ് ചെയ്യൂ:\n\n\n$link",
      );
    } catch (e) {
      debugPrint("Share failed: $e");
    }
  }
}
