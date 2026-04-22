// import 'package:flutter/material.dart';

// class SharePriceCard extends StatelessWidget {
//   static final repaintKey = GlobalKey();

//   final double gold22;
//   final double gold24;
//   final double silver;

//   const SharePriceCard({
//     super.key,
//     required this.gold22,
//     required this.gold24,
//     required this.silver,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return RepaintBoundary(
//       key: repaintKey,
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(18),
//           gradient: const LinearGradient(
//             colors: [
//               Color(0xFF2F2619),
//               Color(0xFF1C1C1E),
//               Color(0xFF2A2A2F),
//             ],
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text("Kerala Gold Rate Today",
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18)),
//             const SizedBox(height: 12),
//             _row("22K Gold", "₹ ${gold22.toStringAsFixed(0)}"),
//             _row("24K Gold", "₹ ${gold24.toStringAsFixed(0)}"),
//             _row("Silver", "₹ ${silver.toStringAsFixed(0)}"),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _row(String t, String v) => Padding(
//         padding: const EdgeInsets.symmetric(vertical: 4),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(t, style: const TextStyle(color: Colors.white70)),
//             Text(v,
//                 style: const TextStyle(
//                     color: Color(0xFFD9A441), fontWeight: FontWeight.bold)),
//           ],
//         ),
//       );
// }
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class SharePriceCard extends StatelessWidget {
//   final double gold22;
//   final double gold24;
//   final double silver;

//   const SharePriceCard({
//     super.key,
//     required this.gold22,
//     required this.gold24,
//     required this.silver,
//   });

//   String format(num n) => NumberFormat("#,##0", "en_IN").format(n);

//   @override
//   Widget build(BuildContext context) {
//     final now = DateTime.now();
//     final date = DateFormat("dd MMM yyyy, hh:mm a").format(now);

//     return Material(
//       color: Colors.transparent,
//       child: Container(
//         width: 600,
//         padding: const EdgeInsets.all(24),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(24),
//           gradient: const LinearGradient(
//             colors: [
//               Color(0xFF1C1C1E),
//               Color(0xFF2C2C2E),
//               Color(0xFF1C1C1E),
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             /// 🔶 HEADER
//             Row(
//               children: const [
//                 CircleAvatar(
//                   backgroundColor: Color(0xFFD9A441),
//                   child: Text("₹",
//                       style: TextStyle(
//                           color: Colors.black, fontWeight: FontWeight.bold)),
//                 ),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     "Kerala Gold Price Live",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 6),

//             Text(
//               date,
//               style: const TextStyle(color: Colors.white70, fontSize: 12),
//             ),

//             const SizedBox(height: 20),

//             /// 🟡 GOLD 22K (MAIN FOCUS)
//             _bigCard(
//               "22K Gold (1g)",
//               "₹ ${format(gold22)}",
//               highlight: true,
//             ),

//             const SizedBox(height: 12),

//             /// 🟡 GOLD 24K
//             _smallCard("18K Gold (1g)", "₹ ${format(gold24)}"),

//             const SizedBox(height: 12),

//             /// ⚪ SILVER
//             _smallCard("Silver (1g)", "₹ ${format(silver)}"),

//             const SizedBox(height: 20),

//             /// 🔻 FOOTER
//             Container(
//               padding: const EdgeInsets.symmetric(vertical: 10),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 color: Colors.white.withOpacity(0.05),
//               ),
//               child: const Column(
//                 children: [
//                   Text(
//                     "Download App for Live Updates",
//                     style: TextStyle(
//                       color: Color(0xFFD9A441),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 4),
//                   Text(
//                     "Kerala Gold Price Live",
//                     style: TextStyle(color: Colors.white70, fontSize: 12),
//                   ),
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔶 BIG CARD
//   Widget _bigCard(String title, String value, {bool highlight = false}) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         gradient: const LinearGradient(
//           colors: [Color(0xFF2F2619), Color(0xFF1C1C1E)],
//         ),
//         border: Border.all(
//           color: highlight ? const Color(0xFFD9A441) : Colors.white24,
//           width: 1.2,
//         ),
//       ),
//       child: Column(
//         children: [
//           Text(title,
//               style: const TextStyle(color: Colors.white70, fontSize: 14)),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Color(0xFFFFE7B7),
//               fontSize: 28,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔶 SMALL CARD
//   Widget _smallCard(String title, String value) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         color: Colors.white.withOpacity(0.05),
//         border: Border.all(color: Colors.white24),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(title, style: const TextStyle(color: Colors.white70)),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Color(0xFFD9A441),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SharePriceCard extends StatelessWidget {
  final double gold22;
  final double gold24;
  final double silver;

  const SharePriceCard({
    super.key,
    required this.gold22,
    required this.gold24,
    required this.silver,
  });

  String format(num n) => NumberFormat("#,##0", "en_IN").format(n);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final date = DateFormat("dd MMM yyyy, hh:mm a").format(now);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: 600,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF1C1C1E),
              Color(0xFF2C2C2E),
              Color(0xFF1C1C1E),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// 🔥 HEADER WITH SHARP LOGO
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD9A441).withOpacity(0.4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      "assets/icon/logo.png",
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "Kerala Gold Price Live",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              date,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),

            const SizedBox(height: 20),

            /// GOLD 22K
            _bigCard(
              "22K Gold (1g)",
              "₹ ${format(gold22)}",
            ),

            const SizedBox(height: 12),

            /// GOLD 24K
            _smallCard(
              "18K Gold (1g)",
              "₹ ${format(gold24)}",
            ),

            const SizedBox(height: 12),

            /// SILVER
            _smallCard(
              "Silver (1g)",
              "₹ ${format(silver)}",
            ),

            const SizedBox(height: 20),

            /// FOOTER
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white.withOpacity(0.05),
              ),
              child: const Column(
                children: [
                  Text(
                    "ലൈവ് ഗോൾഡ് റേറ്റ് ഇപ്പോൾ പരിശോധിക്കൂ",
                    style: TextStyle(
                      color: Color(0xFFD9A441),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Kerala Gold Price Live",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigCard(String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF2F2619), Color(0xFF1C1C1E)],
        ),
        border: Border.all(
          color: const Color(0xFFD9A441),
          width: 1.2,
        ),
      ),
      child: Column(
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFFFE7B7),
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallCard(String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.white70)),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFD9A441),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
