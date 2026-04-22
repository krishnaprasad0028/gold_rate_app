// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:intl/intl.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   // ---------------- ADS ----------------
//   BannerAd? _bannerAd;
//   bool _isBannerLoaded = false;

//   InterstitialAd? _openInterstitialAd;
//   InterstitialAd? _refreshInterstitialAd;

//   bool _openAdShownOnce = false;

//   // TEST IDs (Safe)
//   final String _bannerAdUnitId = "ca-app-pub-3940256099942544/6300978111";
//   final String _interstitialAdUnitId = "ca-app-pub-3940256099942544/1033173712";

//   @override
//   void initState() {
//     super.initState();

//     MobileAds.instance.initialize();

//     _loadBannerAd();
//     _loadOpenInterstitialAd(); // ✅ show after loaded + 4 seconds
//     _loadRefreshInterstitialAd();
//   }

//   // ---------------- BANNER ----------------
//   void _loadBannerAd() {
//     _bannerAd = BannerAd(
//       adUnitId: _bannerAdUnitId,
//       size: AdSize.banner,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdLoaded: (ad) {
//           setState(() {
//             _isBannerLoaded = true;
//           });
//         },
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           setState(() {
//             _isBannerLoaded = false;
//           });
//         },
//       ),
//     )..load();
//   }

//   // ---------------- OPEN INTERSTITIAL (after 4 sec) ----------------
//   void _loadOpenInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           _openInterstitialAd = ad;

//           // ✅ Wait 4 seconds AFTER ad loaded
//           Future.delayed(const Duration(seconds: 4), () {
//             if (!mounted) return;
//             _showOpenInterstitialAdOnce();
//           });
//         },
//         onAdFailedToLoad: (error) {
//           _openInterstitialAd = null;
//         },
//       ),
//     );
//   }

//   void _showOpenInterstitialAdOnce() {
//     if (_openAdShownOnce) return;

//     if (_openInterstitialAd != null) {
//       _openAdShownOnce = true;

//       _openInterstitialAd!.fullScreenContentCallback =
//           FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           _openInterstitialAd = null;
//           _loadOpenInterstitialAd(); // preload next
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           _openInterstitialAd = null;
//           _loadOpenInterstitialAd();
//         },
//       );

//       _openInterstitialAd!.show();
//     }
//   }

//   // ---------------- REFRESH INTERSTITIAL ----------------
//   void _loadRefreshInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           _refreshInterstitialAd = ad;
//         },
//         onAdFailedToLoad: (error) {
//           _refreshInterstitialAd = null;
//         },
//       ),
//     );
//   }

//   void _showRefreshInterstitialAd() {
//     if (_refreshInterstitialAd != null) {
//       _refreshInterstitialAd!.fullScreenContentCallback =
//           FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           _refreshInterstitialAd = null;
//           _loadRefreshInterstitialAd();
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           _refreshInterstitialAd = null;
//           _loadRefreshInterstitialAd();
//         },
//       );

//       _refreshInterstitialAd!.show();
//     } else {
//       _loadRefreshInterstitialAd();
//     }
//   }

//   @override
//   void dispose() {
//     _bannerAd?.dispose();
//     _openInterstitialAd?.dispose();
//     _refreshInterstitialAd?.dispose();
//     super.dispose();
//   }

//   // ---------------- HELPERS ----------------
//   String _formatNumber(num value) {
//     final formatter = NumberFormat("#,##0", "en_IN");
//     return formatter.format(value);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final docRef = FirebaseFirestore.instance.collection("rates").doc("today");

//     return Scaffold(
//       backgroundColor: Colors.white,

//       // ✅ Banner always bottom
//       bottomNavigationBar: _isBannerLoaded && _bannerAd != null
//           ? SafeArea(
//               child: SizedBox(
//                 height: _bannerAd!.size.height.toDouble(),
//                 width: double.infinity,
//                 child: AdWidget(ad: _bannerAd!),
//               ),
//             )
//           : null,

//       body: SafeArea(
//         child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//           stream: docRef.snapshots(),
//           builder: (context, snapshot) {
//             if (snapshot.hasError) {
//               return const Center(
//                 child: Text(
//                   "Something went wrong!",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               );
//             }

//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             final data = snapshot.data?.data();
//             if (data == null) {
//               return const Center(
//                 child: Text(
//                   "No rate data found!",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               );
//             }

//             final gold22_1g = (data["gold22_1g"] ?? 0) as num;
//             final gold22_8g = (data["gold22_8g"] ?? 0) as num;
//             final gold24_1g = (data["gold24_1g"] ?? 0) as num;
//             final silver_1g = (data["silver_1g"] ?? 0) as num;

//             final Timestamp? ts = data["updatedAt"];
//             final updatedAt = ts?.toDate();

//             final liveTimeText = updatedAt == null
//                 ? DateFormat("dd.MM.yyyy  hh.mm a").format(DateTime.now())
//                 : DateFormat("dd.MM.yyyy  hh.mm a").format(updatedAt);

//             final updatedText = updatedAt == null
//                 ? "--"
//                 : DateFormat("dd MMM yyyy, hh:mm a").format(updatedAt);

//             return Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // TOP LIVE ROW
//                   Row(
//                     children: [
//                       const CircleAvatar(
//                         radius: 6,
//                         backgroundColor: Colors.red,
//                       ),
//                       const SizedBox(width: 8),
//                       const Text(
//                         "Live",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.red,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Text(
//                         liveTimeText,
//                         style: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                       const Spacer(),
//                       IconButton(
//                         onPressed: () {
//                           // ✅ Interstitial on refresh click
//                           _showRefreshInterstitialAd();
//                         },
//                         icon: const Icon(
//                           Icons.refresh,
//                           size: 26,
//                           color: Colors.black,
//                         ),
//                       )
//                     ],
//                   ),

//                   const SizedBox(height: 22),

//                   // TITLE
//                   const Text(
//                     "All Kerala Gold Rate Live",
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.black,
//                       fontFamily: "Poppins",
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   const Text(
//                     "(സ്വർണ്ണ വില)",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black87,
//                       fontFamily: "Poppins",
//                     ),
//                   ),

//                   const SizedBox(height: 18),

//                   // CARD
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(18),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(20),
//                       gradient: const LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [
//                           Color(0xFFFFF3D1),
//                           Color(0xFFFFE39A),
//                         ],
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const GoldText(title: "91.6 Gold", sub: "(22ct)"),
//                         const SizedBox(height: 10),
//                         RateRow(
//                           label: "ഒരു ഗ്രാം ( 1gm )",
//                           value: _formatNumber(gold22_1g),
//                         ),
//                         const SizedBox(height: 6),
//                         RateRow(
//                           label: "ഒരു പവൻ ( 8gm )",
//                           value: _formatNumber(gold22_8g),
//                         ),
//                         const SizedBox(height: 18),
//                         const GoldText(title: "99.9 Gold", sub: "(24ct)"),
//                         const SizedBox(height: 10),
//                         RateRow(
//                           label: "ഒരു ഗ്രാം ( 1gm )",
//                           value: _formatNumber(gold24_1g),
//                         ),
//                         const SizedBox(height: 18),
//                         const GoldText(title: "99.9 Silver", sub: ""),
//                         const SizedBox(height: 10),
//                         RateRow(
//                           label: "ഒരു ഗ്രാം ( 1gm )",
//                           value: _formatNumber(silver_1g),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   Text(
//                     "Last Updated: $updatedText",
//                     style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black54,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// // -------- SMALL WIDGETS ----------

// class GoldText extends StatelessWidget {
//   final String title;
//   final String sub;

//   const GoldText({super.key, required this.title, required this.sub});

//   @override
//   Widget build(BuildContext context) {
//     return RichText(
//       text: TextSpan(
//         style: const TextStyle(
//           fontSize: 22,
//           fontWeight: FontWeight.w800,
//           color: Colors.black,
//           fontFamily: "Poppins",
//         ),
//         children: [
//           TextSpan(text: title),
//           if (sub.isNotEmpty)
//             TextSpan(
//               text: " $sub",
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// class RateRow extends StatelessWidget {
//   final String label;
//   final String value;

//   const RateRow({
//     super.key,
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: Text(
//             label,
//             style: const TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w700,
//               color: Colors.black,
//             ),
//           ),
//         ),
//         const Text(
//           " : ",
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w900,
//             color: Color(0xFF0B4F3C),
//           ),
//         ),
//       ],
//     );
//   }
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:intl/intl.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   // ---------------- ADS ----------------
//   BannerAd? _bannerAd;
//   bool _isBannerLoaded = false;

//   InterstitialAd? _openInterstitialAd;
//   InterstitialAd? _refreshInterstitialAd;

//   bool _openAdShownOnce = false;

//   // TEST IDs (Safe)
//   final String _bannerAdUnitId = "ca-app-pub-3940256099942544/6300978111";
//   final String _interstitialAdUnitId = "ca-app-pub-3940256099942544/1033173712";

//   @override
//   void initState() {
//     super.initState();

//     MobileAds.instance.initialize();

//     _loadBannerAd();
//     _loadOpenInterstitialAd(); // show after loaded + 4 seconds
//     _loadRefreshInterstitialAd();
//   }

//   // ---------------- BANNER ----------------
//   void _loadBannerAd() {
//     _bannerAd = BannerAd(
//       adUnitId: _bannerAdUnitId,
//       size: AdSize.banner,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdLoaded: (ad) {
//           if (!mounted) return;
//           setState(() => _isBannerLoaded = true);
//         },
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           if (!mounted) return;
//           setState(() => _isBannerLoaded = false);
//         },
//       ),
//     )..load();
//   }

//   // ---------------- OPEN INTERSTITIAL (after 4 sec) ----------------
//   void _loadOpenInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           _openInterstitialAd = ad;

//           // show after 4 seconds AFTER ad loaded
//           Future.delayed(const Duration(seconds: 4), () {
//             if (!mounted) return;
//             _showOpenInterstitialAdOnce();
//           });
//         },
//         onAdFailedToLoad: (error) {
//           _openInterstitialAd = null;
//         },
//       ),
//     );
//   }

//   void _showOpenInterstitialAdOnce() {
//     if (_openAdShownOnce) return;

//     if (_openInterstitialAd != null) {
//       _openAdShownOnce = true;

//       _openInterstitialAd!.fullScreenContentCallback =
//           FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           _openInterstitialAd = null;
//           _loadOpenInterstitialAd();
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           _openInterstitialAd = null;
//           _loadOpenInterstitialAd();
//         },
//       );

//       _openInterstitialAd!.show();
//     }
//   }

//   // ---------------- REFRESH INTERSTITIAL ----------------
//   void _loadRefreshInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           _refreshInterstitialAd = ad;
//         },
//         onAdFailedToLoad: (error) {
//           _refreshInterstitialAd = null;
//         },
//       ),
//     );
//   }

//   void _showRefreshInterstitialAd() {
//     if (_refreshInterstitialAd != null) {
//       _refreshInterstitialAd!.fullScreenContentCallback =
//           FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           _refreshInterstitialAd = null;
//           _loadRefreshInterstitialAd();
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           _refreshInterstitialAd = null;
//           _loadRefreshInterstitialAd();
//         },
//       );

//       _refreshInterstitialAd!.show();
//     } else {
//       _loadRefreshInterstitialAd();
//     }
//   }

//   @override
//   void dispose() {
//     _bannerAd?.dispose();
//     _openInterstitialAd?.dispose();
//     _refreshInterstitialAd?.dispose();
//     super.dispose();
//   }

//   // ---------------- HELPERS ----------------
//   String _formatNumber(num value) {
//     final formatter = NumberFormat("#,##0", "en_IN");
//     return formatter.format(value);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final docRef = FirebaseFirestore.instance.collection("rates").doc("today");

//     return Scaffold(
//       backgroundColor: const Color(0xFF07070A),

//       // ✅ Banner always bottom
//       bottomNavigationBar: _isBannerLoaded && _bannerAd != null
//           ? SafeArea(
//               child: SizedBox(
//                 height: _bannerAd!.size.height.toDouble(),
//                 width: double.infinity,
//                 child: AdWidget(ad: _bannerAd!),
//               ),
//             )
//           : null,

//       // No AppBar
//       body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//         stream: docRef.snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.hasError) {
//             return const Center(
//               child: Text(
//                 "Something went wrong!",
//                 style: TextStyle(color: Colors.white),
//               ),
//             );
//           }

//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final data = snapshot.data?.data();
//           if (data == null) {
//             return const Center(
//               child: Text(
//                 "No rate data found!",
//                 style: TextStyle(color: Colors.white),
//               ),
//             );
//           }

//           final gold22_1g = (data["gold22_1g"] ?? 0) as num;
//           final gold22_8g = (data["gold22_8g"] ?? 0) as num;
//           final gold24_1g = (data["gold24_1g"] ?? 0) as num;
//           final silver_1g = (data["silver_1g"] ?? 0) as num;

//           final Timestamp? ts = data["updatedAt"];
//           final updatedAt = ts?.toDate();

//           final liveTimeText = updatedAt == null
//               ? DateFormat("dd.MM.yyyy  hh.mm a").format(DateTime.now())
//               : DateFormat("dd.MM.yyyy  hh.mm a").format(updatedAt);

//           final updatedText = updatedAt == null
//               ? "--"
//               : DateFormat("dd MMM yyyy, hh:mm a").format(updatedAt);

//           return Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF07070A),
//                   Color(0xFF11111A),
//                   Color(0xFF07070A),
//                 ],
//               ),
//             ),
//             child: SafeArea(
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: ConstrainedBox(
//                       constraints:
//                           BoxConstraints(minHeight: constraints.maxHeight),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 14),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // TOP HEADER (Glass)
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.all(16),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(22),
//                                 color: Colors.white.withOpacity(0.06),
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(0.12),
//                                   width: 1,
//                                 ),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: 42,
//                                     height: 42,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(14),
//                                       gradient: const LinearGradient(
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                         colors: [
//                                           Color(0xFFFFD36E),
//                                           Color(0xFFFFA63D),
//                                         ],
//                                       ),
//                                     ),
//                                     child: const Icon(
//                                       Icons.currency_rupee_rounded,
//                                       color: Color(0xFF1A1A1A),
//                                       size: 22,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: const [
//                                         Text(
//                                           "All Kerala Gold Rate Live",
//                                           style: TextStyle(
//                                             fontSize: 16,
//                                             fontWeight: FontWeight.w800,
//                                             color: Colors.white,
//                                             fontFamily: "Poppins",
//                                           ),
//                                         ),
//                                         SizedBox(height: 2),
//                                         Text(
//                                           "Todays Rates • Live Update",
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w600,
//                                             color: Colors.white60,
//                                             fontFamily: "Poppins",
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   InkWell(
//                                     borderRadius: BorderRadius.circular(16),
//                                     onTap: _showRefreshInterstitialAd,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(10),
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(16),
//                                         color: Colors.white.withOpacity(0.08),
//                                         border: Border.all(
//                                           color: Colors.white.withOpacity(0.10),
//                                         ),
//                                       ),
//                                       child: const Icon(
//                                         Icons.refresh_rounded,
//                                         color: Colors.white,
//                                         size: 22,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 14),

//                             // LIVE CHIP ROW
//                             Row(
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 12,
//                                     vertical: 8,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(30),
//                                     color: Colors.red.withOpacity(0.12),
//                                     border: Border.all(
//                                       color: Colors.red.withOpacity(0.35),
//                                     ),
//                                   ),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: const [
//                                       Icon(Icons.circle,
//                                           size: 10, color: Colors.red),
//                                       SizedBox(width: 8),
//                                       Text(
//                                         "LIVE",
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w800,
//                                           color: Colors.red,
//                                           letterSpacing: 1.1,
//                                           fontFamily: "Poppins",
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(width: 10),
//                                 Expanded(
//                                   child: Text(
//                                     liveTimeText,
//                                     style: const TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.white60,
//                                       fontFamily: "Poppins",
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 18),

//                             // SECTION TITLE
//                             Row(
//                               children: const [
//                                 Text(
//                                   "Todays Rates",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w800,
//                                     color: Colors.white,
//                                     fontFamily: "Poppins",
//                                   ),
//                                 ),
//                                 SizedBox(width: 8),
//                                 Icon(Icons.trending_up_rounded,
//                                     size: 18, color: Color(0xFFFFD36E)),
//                               ],
//                             ),

//                             const SizedBox(height: 14),

//                             // 3 PREMIUM CARDS
//                             _RatePremiumCard(
//                               title: "22K Gold (91.6)",
//                               subtitle: "1 Gram & 1 Pavan",
//                               icon: Icons.diamond_rounded,
//                               topValue: "₹ ${_formatNumber(gold22_1g)}",
//                               topLabel: "1 Gram",
//                               bottomValue: "₹ ${_formatNumber(gold22_8g)}",
//                               bottomLabel: "1 Pavan (8gm)",
//                             ),

//                             const SizedBox(height: 14),

//                             _RatePremiumCard(
//                               title: "24K Gold (99.9)",
//                               subtitle: "Pure Gold Rate",
//                               icon: Icons.workspace_premium_rounded,
//                               topValue: "₹ ${_formatNumber(gold24_1g)}",
//                               topLabel: "1 Gram",
//                               bottomValue: "—",
//                               bottomLabel: " ",
//                               single: true,
//                             ),

//                             const SizedBox(height: 14),

//                             _RatePremiumCard(
//                               title: "Silver (99.9)",
//                               subtitle: "Silver Rate",
//                               icon: Icons.circle,
//                               topValue: "₹ ${_formatNumber(silver_1g)}",
//                               topLabel: "1 Gram",
//                               bottomValue: "—",
//                               bottomLabel: " ",
//                               single: true,
//                               silver: true,
//                             ),

//                             const SizedBox(height: 14),

//                             // LAST UPDATED
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 14,
//                                 vertical: 12,
//                               ),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(18),
//                                 color: Colors.white.withOpacity(0.06),
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(0.10),
//                                 ),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Icon(Icons.update_rounded,
//                                       size: 18, color: Colors.white54),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: Text(
//                                       "Last Updated: $updatedText",
//                                       style: const TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.white60,
//                                         fontFamily: "Poppins",
//                                       ),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 12),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ---------------- PREMIUM CARD WIDGETS ----------------

// class _RatePremiumCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final IconData icon;

//   final String topValue;
//   final String topLabel;

//   final String bottomValue;
//   final String bottomLabel;

//   final bool single;
//   final bool silver;

//   const _RatePremiumCard({
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.topValue,
//     required this.topLabel,
//     required this.bottomValue,
//     required this.bottomLabel,
//     this.single = false,
//     this.silver = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(24),
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: silver
//               ? [
//                   Colors.white.withOpacity(0.10),
//                   Colors.white.withOpacity(0.04),
//                 ]
//               : [
//                   const Color(0xFFFFD36E).withOpacity(0.18),
//                   Colors.white.withOpacity(0.04),
//                 ],
//         ),
//         border: Border.all(
//           color: silver
//               ? Colors.white.withOpacity(0.14)
//               : const Color(0xFFFFD36E).withOpacity(0.22),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 42,
//                 height: 42,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: Colors.white.withOpacity(0.06),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.10),
//                   ),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: silver
//                       ? const Color(0xFFC0C0C0)
//                       : const Color(0xFFFFD36E),
//                   size: 22,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w800,
//                         color: Colors.white,
//                         fontFamily: "Poppins",
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white60,
//                         fontFamily: "Poppins",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           _MiniRateTile(label: topLabel, value: topValue, gold: !silver),
//           if (!single) ...[
//             const SizedBox(height: 10),
//             _MiniRateTile(
//                 label: bottomLabel, value: bottomValue, gold: !silver),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _MiniRateTile extends StatelessWidget {
//   final String label;
//   final String value;
//   final bool gold;

//   const _MiniRateTile({
//     required this.label,
//     required this.value,
//     required this.gold,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         color: Colors.white.withOpacity(0.06),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.10),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.white70,
//                 fontFamily: "Poppins",
//               ),
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w900,
//               color: gold ? const Color(0xFFFFD36E) : const Color(0xFFC0C0C0),
//               fontFamily: "Poppins",
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:intl/intl.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   // ---------------- ADS ----------------
//   BannerAd? _bannerAd;
//   bool _isBannerLoaded = false;

//   InterstitialAd? _openInterstitialAd;
//   InterstitialAd? _refreshInterstitialAd;

//   bool _openAdShownOnce = false;

//   // TEST IDs (Safe)
//   final String _bannerAdUnitId = "ca-app-pub-3940256099942544/6300978111";
//   final String _interstitialAdUnitId = "ca-app-pub-3940256099942544/1033173712";

//   @override
//   void initState() {
//     super.initState();

//     MobileAds.instance.initialize();

//     _loadBannerAd();
//     _loadOpenInterstitialAd(); // show after loaded + 4 seconds
//     _loadRefreshInterstitialAd();
//   }

//   // ---------------- BANNER ----------------
//   void _loadBannerAd() {
//     _bannerAd = BannerAd(
//       adUnitId: _bannerAdUnitId,
//       size: AdSize.banner,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdLoaded: (ad) {
//           if (!mounted) return;
//           setState(() => _isBannerLoaded = true);
//         },
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           if (!mounted) return;
//           setState(() => _isBannerLoaded = false);
//         },
//       ),
//     )..load();
//   }

//   // ---------------- OPEN INTERSTITIAL (after 4 sec) ----------------
//   void _loadOpenInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           _openInterstitialAd = ad;

//           // show after 4 seconds AFTER ad loaded
//           Future.delayed(const Duration(seconds: 4), () {
//             if (!mounted) return;
//             _showOpenInterstitialAdOnce();
//           });
//         },
//         onAdFailedToLoad: (error) {
//           _openInterstitialAd = null;
//         },
//       ),
//     );
//   }

//   void _showOpenInterstitialAdOnce() {
//     if (_openAdShownOnce) return;

//     if (_openInterstitialAd != null) {
//       _openAdShownOnce = true;

//       _openInterstitialAd!.fullScreenContentCallback =
//           FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           _openInterstitialAd = null;
//           _loadOpenInterstitialAd();
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           _openInterstitialAd = null;
//           _loadOpenInterstitialAd();
//         },
//       );

//       _openInterstitialAd!.show();
//     }
//   }

//   // ---------------- REFRESH INTERSTITIAL ----------------
//   void _loadRefreshInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           _refreshInterstitialAd = ad;
//         },
//         onAdFailedToLoad: (error) {
//           _refreshInterstitialAd = null;
//         },
//       ),
//     );
//   }

//   void _showRefreshInterstitialAd() {
//     if (_refreshInterstitialAd != null) {
//       _refreshInterstitialAd!.fullScreenContentCallback =
//           FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           ad.dispose();
//           _refreshInterstitialAd = null;
//           _loadRefreshInterstitialAd();
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) {
//           ad.dispose();
//           _refreshInterstitialAd = null;
//           _loadRefreshInterstitialAd();
//         },
//       );

//       _refreshInterstitialAd!.show();
//     } else {
//       _loadRefreshInterstitialAd();
//     }
//   }

//   @override
//   void dispose() {
//     _bannerAd?.dispose();
//     _openInterstitialAd?.dispose();
//     _refreshInterstitialAd?.dispose();
//     super.dispose();
//   }

//   // ---------------- HELPERS ----------------
//   String _formatNumber(num value) {
//     final formatter = NumberFormat("#,##0", "en_IN");
//     return formatter.format(value);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final docRef = FirebaseFirestore.instance.collection("rates").doc("today");

//     return Scaffold(
//       backgroundColor: const Color(0xFF07070A),

//       // ✅ Banner always bottom
//       bottomNavigationBar: _isBannerLoaded && _bannerAd != null
//           ? SafeArea(
//               child: SizedBox(
//                 height: _bannerAd!.size.height.toDouble(),
//                 width: double.infinity,
//                 child: AdWidget(ad: _bannerAd!),
//               ),
//             )
//           : null,

//       // No AppBar
//       body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//         stream: docRef.snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.hasError) {
//             return const Center(
//               child: Text(
//                 "Something went wrong!",
//                 style: TextStyle(color: Colors.white),
//               ),
//             );
//           }

//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final data = snapshot.data?.data();
//           if (data == null) {
//             return const Center(
//               child: Text(
//                 "No rate data found!",
//                 style: TextStyle(color: Colors.white),
//               ),
//             );
//           }

//           final gold22_1g = (data["gold22_1g"] ?? 0) as num;
//           final gold22_8g = (data["gold22_8g"] ?? 0) as num;
//           final gold24_1g = (data["gold24_1g"] ?? 0) as num;
//           final silver_1g = (data["silver_1g"] ?? 0) as num;

//           final Timestamp? ts = data["updatedAt"];
//           final updatedAt = ts?.toDate();

//           final liveTimeText = updatedAt == null
//               ? DateFormat("dd.MM.yyyy  hh.mm a").format(DateTime.now())
//               : DateFormat("dd.MM.yyyy  hh.mm a").format(updatedAt);

//           final updatedText = updatedAt == null
//               ? "--"
//               : DateFormat("dd MMM yyyy, hh:mm a").format(updatedAt);

//           return Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF07070A),
//                   Color(0xFF11111A),
//                   Color(0xFF07070A),
//                 ],
//               ),
//             ),
//             child: SafeArea(
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: ConstrainedBox(
//                       constraints:
//                           BoxConstraints(minHeight: constraints.maxHeight),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 14),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // TOP HEADER (Glass)
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.all(16),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(22),
//                                 color: Colors.white.withOpacity(0.06),
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(0.12),
//                                   width: 1,
//                                 ),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: 42,
//                                     height: 42,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(14),
//                                       gradient: const LinearGradient(
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                         colors: [
//                                           Color(0xFFFFD36E),
//                                           Color(0xFFFFA63D),
//                                         ],
//                                       ),
//                                     ),
//                                     child: const Icon(
//                                       Icons.currency_rupee_rounded,
//                                       color: Color(0xFF1A1A1A),
//                                       size: 22,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: const [
//                                         Text(
//                                           "All Kerala Gold Rate Live",
//                                           style: TextStyle(
//                                             fontSize: 16,
//                                             fontWeight: FontWeight.w800,
//                                             color: Colors.white,
//                                             fontFamily: "Poppins",
//                                           ),
//                                         ),
//                                         SizedBox(height: 2),
//                                         Text(
//                                           "ഇന്നത്തെ സ്വർണ്ണ വില • Live Update",
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w600,
//                                             color: Colors.white60,
//                                             fontFamily: "Poppins",
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   InkWell(
//                                     borderRadius: BorderRadius.circular(16),
//                                     onTap: _showRefreshInterstitialAd,
//                                     child: Container(
//                                       padding: const EdgeInsets.all(10),
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(16),
//                                         color: Colors.white.withOpacity(0.08),
//                                         border: Border.all(
//                                           color: Colors.white.withOpacity(0.10),
//                                         ),
//                                       ),
//                                       child: const Icon(
//                                         Icons.refresh_rounded,
//                                         color: Colors.white,
//                                         size: 22,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 14),

//                             // LIVE CHIP ROW
//                             Row(
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 12,
//                                     vertical: 8,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(30),
//                                     color: Colors.red.withOpacity(0.12),
//                                     border: Border.all(
//                                       color: Colors.red.withOpacity(0.35),
//                                     ),
//                                   ),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: const [
//                                       Icon(Icons.circle,
//                                           size: 10, color: Colors.red),
//                                       SizedBox(width: 8),
//                                       Text(
//                                         "LIVE",
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w800,
//                                           color: Colors.red,
//                                           letterSpacing: 1.1,
//                                           fontFamily: "Poppins",
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(width: 10),
//                                 Expanded(
//                                   child: Text(
//                                     "ലൈവ് സമയം : $liveTimeText",
//                                     style: const TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.white60,
//                                       fontFamily: "Poppins",
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 18),

//                             // SECTION TITLE
//                             Row(
//                               children: const [
//                                 Text(
//                                   "Todays Rates",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w800,
//                                     color: Colors.white,
//                                     fontFamily: "Poppins",
//                                   ),
//                                 ),
//                                 SizedBox(width: 8),
//                                 Text(
//                                   "(ഇന്നത്തെ വില)",
//                                   style: TextStyle(
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w700,
//                                     color: Colors.white60,
//                                     fontFamily: "Poppins",
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 14),

//                             // 22K CARD
//                             _RatePremiumCard(
//                               title: "22K Gold (91.6)",
//                               subtitle: "22 കാരറ്റ് സ്വർണം",
//                               icon: Icons.diamond_rounded,
//                               topValue: "₹ ${_formatNumber(gold22_1g)}",
//                               topLabel: "1 Gram (ഒരു ഗ്രാം)",
//                               bottomValue: "₹ ${_formatNumber(gold22_8g)}",
//                               bottomLabel: "1 Pavan (ഒരു പവൻ / 8gm)",
//                             ),

//                             const SizedBox(height: 14),

//                             // 24K CARD
//                             _RatePremiumCard(
//                               title: "24K Gold (99.9)",
//                               subtitle: "24 കാരറ്റ് സ്വർണം",
//                               icon: Icons.workspace_premium_rounded,
//                               topValue: "₹ ${_formatNumber(gold24_1g)}",
//                               topLabel: "1 Gram (ഒരു ഗ്രാം)",
//                               bottomValue: "—",
//                               bottomLabel: " ",
//                               single: true,
//                             ),

//                             const SizedBox(height: 14),

//                             // SILVER CARD
//                             _RatePremiumCard(
//                               title: "Silver (99.9)",
//                               subtitle: "വെള്ളി (Silver)",
//                               icon: Icons.circle,
//                               topValue: "₹ ${_formatNumber(silver_1g)}",
//                               topLabel: "1 Gram (ഒരു ഗ്രാം)",
//                               bottomValue: "—",
//                               bottomLabel: " ",
//                               single: true,
//                               silver: true,
//                             ),

//                             const SizedBox(height: 14),

//                             // LAST UPDATED
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 14,
//                                 vertical: 12,
//                               ),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(18),
//                                 color: Colors.white.withOpacity(0.06),
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(0.10),
//                                 ),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Icon(Icons.update_rounded,
//                                       size: 18, color: Colors.white54),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: Text(
//                                       "Last Updated\n(അവസാനം അപ്ഡേറ്റ് ചെയ്തത്): $updatedText",
//                                       style: const TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.white60,
//                                         fontFamily: "Poppins",
//                                         height: 1.3,
//                                       ),
//                                       maxLines: 2,
//                                       softWrap: true,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 12),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ---------------- PREMIUM CARD WIDGETS ----------------

// class _RatePremiumCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final IconData icon;

//   final String topValue;
//   final String topLabel;

//   final String bottomValue;
//   final String bottomLabel;

//   final bool single;
//   final bool silver;

//   const _RatePremiumCard({
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.topValue,
//     required this.topLabel,
//     required this.bottomValue,
//     required this.bottomLabel,
//     this.single = false,
//     this.silver = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(24),
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: silver
//               ? [
//                   Colors.white.withOpacity(0.10),
//                   Colors.white.withOpacity(0.04),
//                 ]
//               : [
//                   const Color(0xFFFFD36E).withOpacity(0.18),
//                   Colors.white.withOpacity(0.04),
//                 ],
//         ),
//         border: Border.all(
//           color: silver
//               ? Colors.white.withOpacity(0.14)
//               : const Color(0xFFFFD36E).withOpacity(0.22),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 42,
//                 height: 42,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: Colors.white.withOpacity(0.06),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.10),
//                   ),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: silver
//                       ? const Color(0xFFC0C0C0)
//                       : const Color(0xFFFFD36E),
//                   size: 22,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w800,
//                         color: Colors.white,
//                         fontFamily: "Poppins",
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white60,
//                         fontFamily: "Poppins",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           _MiniRateTile(label: topLabel, value: topValue, gold: !silver),
//           if (!single) ...[
//             const SizedBox(height: 10),
//             _MiniRateTile(
//                 label: bottomLabel, value: bottomValue, gold: !silver),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _MiniRateTile extends StatelessWidget {
//   final String label;
//   final String value;
//   final bool gold;

//   const _MiniRateTile({
//     required this.label,
//     required this.value,
//     required this.gold,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         color: Colors.white.withOpacity(0.06),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.10),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.white70,
//                 fontFamily: "Poppins",
//               ),
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w900,
//               color: gold ? const Color(0xFFFFD36E) : const Color(0xFFC0C0C0),
//               fontFamily: "Poppins",
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
//
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:intl/intl.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage>
//     with SingleTickerProviderStateMixin {
//   // ---------------- ADS ----------------
//   BannerAd? _bannerAd;
//   bool _isBannerLoaded = false;

//   InterstitialAd? _refreshInterstitialAd;

//   // ✅ High value + policy safe controls
//   int _refreshTapCount = 0;
//   DateTime _lastInterstitialShownAt = DateTime.fromMillisecondsSinceEpoch(0);
//   static const Duration _interstitialCooldown = Duration(seconds: 30);

//   // TEST IDs (replace with real in production)
//   final String _bannerAdUnitId = "ca-app-pub-3940256099942544/6300978111";
//   final String _interstitialAdUnitId = "ca-app-pub-3940256099942544/1033173712";

//   // ---------------- UI ANIMATION ----------------
//   double _refreshAngle = 0;

//   late final AnimationController _rateAnimController;
//   late final Animation<double> _scaleAnim;
//   late final Animation<double> _fadeAnim;

//   @override
//   void initState() {
//     super.initState();

//     _rateAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 350),
//     );

//     _scaleAnim = Tween<double>(begin: 1.0, end: 1.025).animate(
//       CurvedAnimation(parent: _rateAnimController, curve: Curves.easeOutBack),
//     );

//     _fadeAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
//       CurvedAnimation(parent: _rateAnimController, curve: Curves.easeOut),
//     );

//     MobileAds.instance.initialize().then((_) {
//       _loadBannerAd();
//       _loadRefreshInterstitialAd();
//     });
//   }

//   // ---------------- BANNER ----------------
//   void _loadBannerAd() {
//     _bannerAd = BannerAd(
//       adUnitId: _bannerAdUnitId,
//       size: AdSize.banner,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdLoaded: (ad) {
//           if (!mounted) return;
//           setState(() => _isBannerLoaded = true);
//         },
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           if (!mounted) return;
//           setState(() => _isBannerLoaded = false);
//         },
//       ),
//     )..load();
//   }

//   // ---------------- INTERSTITIAL ----------------
//   void _loadRefreshInterstitialAd() {
//     InterstitialAd.load(
//       adUnitId: _interstitialAdUnitId,
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) => _refreshInterstitialAd = ad,
//         onAdFailedToLoad: (error) => _refreshInterstitialAd = null,
//       ),
//     );
//   }

//   bool _canShowInterstitialNow() {
//     return DateTime.now().difference(_lastInterstitialShownAt) >=
//         _interstitialCooldown;
//   }

//   void _showRefreshInterstitialAd() {
//     if (_refreshInterstitialAd == null) {
//       _loadRefreshInterstitialAd();
//       return;
//     }

//     if (!_canShowInterstitialNow()) return;

//     _refreshInterstitialAd!.fullScreenContentCallback =
//         FullScreenContentCallback(
//       onAdShowedFullScreenContent: (ad) {
//         _lastInterstitialShownAt = DateTime.now();
//       },
//       onAdDismissedFullScreenContent: (ad) {
//         ad.dispose();
//         _refreshInterstitialAd = null;
//         _loadRefreshInterstitialAd();
//       },
//       onAdFailedToShowFullScreenContent: (ad, error) {
//         ad.dispose();
//         _refreshInterstitialAd = null;
//         _loadRefreshInterstitialAd();
//       },
//     );

//     _refreshInterstitialAd!.show();
//     _refreshInterstitialAd = null;
//   }

//   // ---------------- REFRESH ACTION ----------------
//   void _onRefreshPressed() {
//     // 🔄 rotate refresh icon
//     setState(() {
//       _refreshAngle += 1;
//     });

//     // ✨ animate rate cards
//     _rateAnimController.forward(from: 0).then((_) {
//       _rateAnimController.reverse();
//     });

//     // 🔥 policy safe interstitial every 3 taps
//     _refreshTapCount++;
//     if (_refreshTapCount % 3 == 0) {
//       _showRefreshInterstitialAd();
//     }
//   }

//   @override
//   void dispose() {
//     _bannerAd?.dispose();
//     _refreshInterstitialAd?.dispose();
//     _rateAnimController.dispose();
//     super.dispose();
//   }

//   // ---------------- HELPERS ----------------
//   String _formatNumber(num value) {
//     final formatter = NumberFormat("#,##0", "en_IN");
//     return formatter.format(value);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final docRef = FirebaseFirestore.instance.collection("rates").doc("today");

//     const bgColor = Color(0xFFF7E2A7);

//     return Scaffold(
//       backgroundColor: bgColor,

//       // ✅ Banner always bottom
//       bottomNavigationBar: _isBannerLoaded && _bannerAd != null
//           ? SafeArea(
//               child: SizedBox(
//                 height: _bannerAd!.size.height.toDouble(),
//                 width: double.infinity,
//                 child: AdWidget(ad: _bannerAd!),
//               ),
//             )
//           : null,

//       body: SafeArea(
//         child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//           stream: docRef.snapshots(),
//           builder: (context, snapshot) {
//             if (snapshot.hasError) {
//               return const Center(
//                 child: Text(
//                   "Something went wrong!",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               );
//             }

//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             final data = snapshot.data?.data();
//             if (data == null) {
//               return const Center(
//                 child: Text(
//                   "No rate data found!",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               );
//             }

//             final gold22_1g = (data["gold22_1g"] ?? 0) as num;
//             final gold22_8g = (data["gold22_8g"] ?? 0) as num;
//             final gold24_1g = (data["gold24_1g"] ?? 0) as num;
//             final silver_1g = (data["silver_1g"] ?? 0) as num;

//             final Timestamp? ts = data["updatedAt"];
//             final updatedAt = ts?.toDate();

//             final liveTimeText = updatedAt == null
//                 ? DateFormat("dd.MM.yyyy  hh:mm a").format(DateTime.now())
//                 : DateFormat("dd.MM.yyyy  hh:mm a").format(updatedAt);

//             return LayoutBuilder(
//               builder: (context, constraints) {
//                 final h = constraints.maxHeight;
//                 final w = constraints.maxWidth;

//                 final pad = w * 0.045;
//                 final gap = h * 0.014;

//                 return Padding(
//                   padding: EdgeInsets.fromLTRB(pad, gap, pad, gap),
//                   child: Column(
//                     children: [
//                       // HEADER
//                       _TopHeaderBar(
//                         refreshAngle: _refreshAngle,
//                         onRefresh: _onRefreshPressed,
//                       ),

//                       SizedBox(height: gap),

//                       // LIVE TIME
//                       Row(
//                         children: [
//                           const _LiveChip(),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: Text(
//                               "ലൈവ് സമയം :  $liveTimeText",
//                               style: TextStyle(
//                                 fontFamily: "Poppins",
//                                 fontSize: h * 0.018,
//                                 fontWeight: FontWeight.w800,
//                                 color: const Color(0xFF1B1B1B),
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),

//                       SizedBox(height: gap),

//                       // CARDS (auto height / only needed)
//                       FadeTransition(
//                         opacity: _fadeAnim,
//                         child: ScaleTransition(
//                           scale: _scaleAnim,
//                           child: Column(
//                             children: [
//                               _RateCard(
//                                 title: "22K Gold (91.6)",
//                                 subTitle: "22 കാരറ്റ് സ്വർണ്ണം",
//                                 topLabel: "ഒരു ഗ്രാം ( 1gm )",
//                                 topValue: "₹ ${_formatNumber(gold22_1g)}",
//                                 bottomLabel: "ഒരു പവൻ ( 8gm )",
//                                 bottomValue: "₹ ${_formatNumber(gold22_8g)}",
//                                 single: false,
//                                 valueColor: const Color(0xFFE0B54B),
//                               ),
//                               SizedBox(height: gap),
//                               _RateCard(
//                                 title: "24K Gold (99.9)",
//                                 subTitle: "24 കാരറ്റ് സ്വർണ്ണം",
//                                 topLabel: "ഒരു ഗ്രാം ( 1gm )",
//                                 topValue: "₹ ${_formatNumber(gold24_1g)}",
//                                 bottomLabel: "",
//                                 bottomValue: "",
//                                 single: true,
//                                 valueColor: const Color(0xFFE0B54B),
//                               ),
//                               SizedBox(height: gap),
//                               _RateCard(
//                                 title: "Silver (99.9)",
//                                 subTitle: "വെള്ളി വില",
//                                 topLabel: "ഒരു ഗ്രാം ( 1gm )",
//                                 topValue: "₹ ${_formatNumber(silver_1g)}",
//                                 bottomLabel: "",
//                                 bottomValue: "",
//                                 single: true,
//                                 valueColor: const Color(0xFFBEBEBE),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       const Spacer(),

//                       // BOTTOM REFRESH HINT
//                       _BottomRefreshHint(onTap: _onRefreshPressed),
//                     ],
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// // ---------------- WIDGETS ----------------

// class _TopHeaderBar extends StatelessWidget {
//   final VoidCallback onRefresh;
//   final double refreshAngle;

//   const _TopHeaderBar({
//     required this.onRefresh,
//     required this.refreshAngle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF1C1C1F),
//             Color(0xFF2B2B30),
//           ],
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.25),
//             blurRadius: 14,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(14),
//               gradient: const LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFFF0C15A),
//                   Color(0xFFB07B2E),
//                 ],
//               ),
//             ),
//             child: const Center(
//               child: Text(
//                 "₹",
//                 style: TextStyle(
//                   fontFamily: "Poppins",
//                   fontSize: 22,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "All Kerala Gold Rate Live",
//                   style: TextStyle(
//                     fontFamily: "Poppins",
//                     fontSize: 15,
//                     fontWeight: FontWeight.w800,
//                     color: Colors.white,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 SizedBox(height: 2),
//                 Text(
//                   "ഇന്നത്തെ സ്വർണ്ണ വില • Live Update",
//                   style: TextStyle(
//                     fontFamily: "Poppins",
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white70,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: onRefresh,
//             child: Container(
//               width: 44,
//               height: 44,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(14),
//                 color: Colors.white.withOpacity(0.08),
//                 border: Border.all(color: Colors.white.withOpacity(0.15)),
//               ),
//               child: Center(
//                 child: AnimatedRotation(
//                   turns: refreshAngle,
//                   duration: const Duration(milliseconds: 450),
//                   curve: Curves.easeOutCubic,
//                   child: const Icon(
//                     Icons.refresh_rounded,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _LiveChip extends StatelessWidget {
//   const _LiveChip();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(40),
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF1B1B1B),
//             Color(0xFF0E0E0E),
//           ],
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: const [
//           Icon(Icons.circle, size: 10, color: Colors.red),
//           SizedBox(width: 8),
//           Text(
//             "LIVE",
//             style: TextStyle(
//               fontFamily: "Poppins",
//               fontSize: 13,
//               fontWeight: FontWeight.w900,
//               color: Colors.red,
//               letterSpacing: 1.0,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _RateCard extends StatelessWidget {
//   final String title;
//   final String subTitle;
//   final String topLabel;
//   final String topValue;
//   final String bottomLabel;
//   final String bottomValue;
//   final bool single;
//   final Color valueColor;

//   const _RateCard({
//     required this.title,
//     required this.subTitle,
//     required this.topLabel,
//     required this.topValue,
//     required this.bottomLabel,
//     required this.bottomValue,
//     required this.single,
//     required this.valueColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF1B1B1B),
//             Color(0xFF2A2A2A),
//           ],
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min, // ✅ auto height only
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontFamily: "Poppins",
//               fontSize: 18,
//               fontWeight: FontWeight.w900,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             subTitle,
//             style: const TextStyle(
//               fontFamily: "Poppins",
//               fontSize: 12,
//               fontWeight: FontWeight.w700,
//               color: Colors.white70,
//             ),
//           ),
//           const SizedBox(height: 10),
//           _InnerRateTile(
//               label: topLabel, value: topValue, valueColor: valueColor),
//           if (!single) ...[
//             const SizedBox(height: 10),
//             _InnerRateTile(
//                 label: bottomLabel, value: bottomValue, valueColor: valueColor),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _InnerRateTile extends StatelessWidget {
//   final String label;
//   final String value;
//   final Color valueColor;

//   const _InnerRateTile({
//     required this.label,
//     required this.value,
//     required this.valueColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         color: Colors.white.withOpacity(0.08),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontFamily: "Poppins",
//                 fontSize: 14,
//                 fontWeight: FontWeight.w800,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontFamily: "Poppins",
//               fontSize: 15,
//               fontWeight: FontWeight.w900,
//               color: valueColor,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _BottomRefreshHint extends StatelessWidget {
//   final VoidCallback onTap;

//   const _BottomRefreshHint({required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Column(
//             children: [
//               Text(
//                 "For Latest Price",
//                 style: TextStyle(
//                   fontFamily: "Poppins",
//                   fontSize: 15,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black,
//                 ),
//               ),
//               SizedBox(height: 2),
//               Text(
//                 "പുതിയ വില അറിയാൻ",
//                 style: TextStyle(
//                   fontFamily: "Poppins",
//                   fontSize: 12,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         GestureDetector(
//           onTap: onTap,
//           child: Container(
//             width: 62,
//             height: 54,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//               color: const Color(0xFF1C1C1F),
//             ),
//             child: const Icon(
//               Icons.refresh_rounded,
//               color: Colors.white,
//               size: 30,
//             ),
//           ),
//         ),
//         const Expanded(
//           child: Column(
//             children: [
//               Text(
//                 "Press.",
//                 style: TextStyle(
//                   fontFamily: "Poppins",
//                   fontSize: 15,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black,
//                 ),
//               ),
//               SizedBox(height: 2),
//               Text(
//                 "അമർത്തുക.",
//                 style: TextStyle(
//                   fontFamily: "Poppins",
//                   fontSize: 12,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'dart:async';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage>
//     with SingleTickerProviderStateMixin {
//   double _refreshAngle = 0;

//   late AnimationController _rateAnimController;
//   late Animation<double> _scaleAnim;
//   late Animation<double> _fadeAnim;
//   late Timer _clockTimer;
//   DateTime _now = DateTime.now();

//   @override
//   void initState() {
//     super.initState();

//     _rateAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );

//     _scaleAnim = Tween(begin: 1.0, end: 1.025).animate(_rateAnimController);
//     _fadeAnim = Tween(begin: 1.0, end: 0.96).animate(_rateAnimController);
//     _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
//       setState(() {
//         _now = DateTime.now();
//       });
//     });
//   }

//   void _onRefreshPressed() {
//     setState(() => _refreshAngle += 1);

//     _rateAnimController.forward(from: 0).then((_) {
//       _rateAnimController.reverse();
//     });
//   }

//   String _format(num n) => NumberFormat("#,##0", "en_IN").format(n);

//   @override
//   Widget build(BuildContext context) {
//     final docRef = FirebaseFirestore.instance.collection("rates").doc("today");

//     return Scaffold(
//       // 🚫 no appbar = full screen

//       body: Container(
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage("assets/images/home_bg.png"),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//           stream: docRef.snapshots(),
//           builder: (context, snap) {
//             if (!snap.hasData) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             final d = snap.data!.data()!;

//             final g22 = d["gold22_1g"] ?? 0;
//             final g22p = d["gold22_8g"] ?? 0;
//             final g24 = d["gold24_1g"] ?? 0;
//             final silver = d["silver_1g"] ?? 0;

//             // final ts = d["updatedAt"] as Timestamp?;
//             // final time = DateFormat("dd.MM.yyyy  hh:mm a")
//             //     .format(ts?.toDate() ?? DateTime.now());
//             // ✅ LIVE DATE + TIME
//             final time = DateFormat("dd.MM.yyyy  hh:mm:ss a").format(_now);
//             return LayoutBuilder(
//               builder: (context, c) {
//                 final gap = c.maxHeight * 0.014;
//                 final pad = c.maxWidth * 0.045;

//                 return Padding(
//                   padding: EdgeInsets.fromLTRB(pad, gap * 2, pad, gap * 2),
//                   child: Column(
//                     children: [
//                       _Header(
//                           refreshAngle: _refreshAngle,
//                           onTap: _onRefreshPressed),
//                       SizedBox(height: gap),
//                       Row(
//                         children: [
//                           const _LiveChip(),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: Text(
//                               "ലൈവ് സമയം :  $time",
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w800,
//                                 fontSize: 14,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: gap),
//                       FadeTransition(
//                         opacity: _fadeAnim,
//                         child: ScaleTransition(
//                           scale: _scaleAnim,
//                           child: Column(
//                             children: [
//                               _RateCard(
//                                 "22K Gold (91.6)",
//                                 "22 കാരറ്റ് സ്വർണ്ണം",
//                                 "ഒരു ഗ്രാം ( 1gm )",
//                                 "₹ ${_format(g22)}",
//                                 "ഒരു പവൻ ( 8gm )",
//                                 "₹ ${_format(g22p)}",
//                               ),
//                               SizedBox(height: gap),
//                               _RateCard(
//                                 "24K Gold (99.9)",
//                                 "24 കാരറ്റ് സ്വർണ്ണം",
//                                 "ഒരു ഗ്രാം ( 1gm )",
//                                 "₹ ${_format(g24)}",
//                                 "",
//                                 "",
//                                 single: true,
//                               ),
//                               SizedBox(height: gap),
//                               _RateCard(
//                                 "Silver (99.9)",
//                                 "വെള്ളി വില",
//                                 "ഒരു ഗ്രാം ( 1gm )",
//                                 "₹ ${_format(silver)}",
//                                 "",
//                                 "",
//                                 single: true,
//                                 silver: true,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       const Spacer(),
//                       _Bottom(onTap: _onRefreshPressed),
//                     ],
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// class _Header extends StatelessWidget {
//   final VoidCallback onTap;
//   final double refreshAngle;

//   const _Header({required this.onTap, required this.refreshAngle});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(top: 30),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         gradient: const LinearGradient(
//           colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
//         ),
//       ),
//       child: Row(
//         children: [
//           const CircleAvatar(
//             backgroundColor: Color(0xFFF0C15A),
//             child: Text("₹",
//                 style: TextStyle(
//                     color: Colors.black, fontWeight: FontWeight.bold)),
//           ),
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("All Kerala Gold Rate Live",
//                     style: TextStyle(
//                         color: Colors.white, fontWeight: FontWeight.bold)),
//                 Text("ഇന്നത്തെ സ്വർണ്ണ വില • Live Update",
//                     style: TextStyle(color: Colors.white70, fontSize: 12)),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: onTap,
//             child: AnimatedRotation(
//               turns: refreshAngle,
//               duration: const Duration(milliseconds: 400),
//               child: const Icon(Icons.refresh, color: Colors.white),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// class _LiveChip extends StatelessWidget {
//   const _LiveChip();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: const Row(
//         children: [
//           Icon(Icons.circle, size: 8, color: Colors.red),
//           SizedBox(width: 6),
//           Text("LIVE",
//               style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }
// }

// class _RateCard extends StatelessWidget {
//   final String t, s, l1, v1, l2, v2;
//   final bool single;
//   final bool silver;

//   const _RateCard(this.t, this.s, this.l1, this.v1, this.l2, this.v2,
//       {this.single = false, this.silver = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         gradient: LinearGradient(
//           colors: silver
//               ? [Color(0xFF3B3B42), Color(0xFF2A2A30)]
//               : [Color(0xFF1B1B1B), Color(0xFF2A2A2A)],
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(t,
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold)),
//           Text(s, style: const TextStyle(color: Colors.white70)),
//           const SizedBox(height: 10),
//           _tile(l1, v1),
//           if (!single) ...[
//             const SizedBox(height: 10),
//             _tile(l2, v2),
//           ]
//         ],
//       ),
//     );
//   }

//   Widget _tile(String l, String v) => Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(.08),
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//                 child: Text(l, style: const TextStyle(color: Colors.white))),
//             Text(v,
//                 style: const TextStyle(
//                     color: Color(0xFFE0B54B), fontWeight: FontWeight.bold)),
//           ],
//         ),
//       );
// }

// class _Bottom extends StatelessWidget {
//   final VoidCallback onTap;
//   const _Bottom({required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Column(
//             children: [
//               Text("For Latest Price",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   )),
//               Text(
//                 "പുതിയ വില അറിയാൻ",
//                 style: const TextStyle(
//                   color: Colors.black,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         // GestureDetector(
//         //   onTap: onTap,
//         //   child: Container(
//         //     padding: const EdgeInsets.all(16),
//         //     decoration: BoxDecoration(
//         //       color: Colors.black,
//         //       borderRadius: BorderRadius.circular(16),
//         //     ),
//         //     child: const Icon(Icons.refresh, color: Colors.white),
//         //   ),
//         // ),
//         GestureDetector(
//           onTap: onTap,
//           child: Container(
//             margin: const EdgeInsets.only(left: 4),
//             padding: const EdgeInsets.all(18),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(18),
//               gradient: const LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF1C1C1F),
//                   Color(0xFF2B2B30),
//                 ],
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.35),
//                   blurRadius: 12,
//                   offset: const Offset(0, 6),
//                 ),
//               ],
//             ),
//             child: const Icon(
//               Icons.refresh_rounded,
//               color: Colors.white,
//               size: 28,
//             ),
//           ),
//         ),

//         const Expanded(
//           child: Column(
//             children: [
//               Text("Press.",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   )),
//               Text(
//                 "അമർത്തുക.",
//                 style: const TextStyle(
//                   color: Colors.black,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'dart:async';
// import '../../../utils/update_checker.dart';
// import '../../../data/local_storage.dart';
// import '../../../features/history/history_page.dart';
// import '../../calculator/gold_calculator_page.dart';
// import '../../../services/local_alert_service.dart';
// import '../../../services/share_service.dart';
// import '../../../widgets/share_price_card.dart';
// import 'dart:ui';
// import 'dart:typed_data';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:flutter/rendering.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage>
//     with SingleTickerProviderStateMixin {
//   double _refreshAngle = 0;
//   final GlobalKey shareCardKey = GlobalKey();

//   late AnimationController _rateAnimController;
//   late Animation<double> _scaleAnim;
//   late Animation<double> _fadeAnim;
//   late Timer _clockTimer;
//   DateTime _now = DateTime.now();

//   @override
//   void initState() {
//     super.initState();
//     //24/02/2026
//     LocalAlertService.scheduleDailyAlert();
//     _rateAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );

//     _scaleAnim = Tween(begin: 1.0, end: 1.025).animate(_rateAnimController);
//     _fadeAnim = Tween(begin: 1.0, end: 0.96).animate(_rateAnimController);

//     _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
//       setState(() => _now = DateTime.now());
//     });

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       UpdateChecker.checkForUpdate(context);
//     });
//   }

//   void _onRefreshPressed() {
//     setState(() => _refreshAngle += 1);
//     _rateAnimController.forward(from: 0).then((_) {
//       _rateAnimController.reverse();
//     });
//   }

//   String _format(num n) => NumberFormat("#,##0", "en_IN").format(n);

//   Future<Uint8List> captureCard() async {
//     RenderRepaintBoundary boundary = shareCardKey.currentContext!
//         .findRenderObject() as RenderRepaintBoundary;

//     final image = await boundary.toImage(pixelRatio: 3);
//     final byteData = await image.toByteData(format: ImageByteFormat.png);

//     return byteData!.buffer.asUint8List();
//   }

//   Future<void> shareImage(Uint8List bytes) async {
//     final directory = await getTemporaryDirectory();
//     final imagePath = '${directory.path}/gold_price.png';

//     File file = File(imagePath);
//     await file.writeAsBytes(bytes);

//     await Share.shareXFiles(
//       [XFile(imagePath)],
//       text: "📊 Today's Gold Price - All Kerala Gold Rate Live\n\n"
//           "Check today's gold & silver price instantly.\n\n"
//           "📲 Download the app:\n"
//           "https://play.google.com/store/apps/details?id=com.aibeta.gold_rate_app",
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final docRef = FirebaseFirestore.instance.collection("rates").doc("today");

//     return Scaffold(
//         body: Stack(
//       children: [
//         Container(
//           // decoration: const BoxDecoration(
//           //   gradient: LinearGradient(
//           //     begin: Alignment.topCenter,
//           //     end: Alignment.bottomCenter,
//           //     colors: [
//           //       Color(0xFFFFF2C2),
//           //       Color(0xFFFFE39A),
//           //       Color(0xFFDCDCDC),
//           //     ],
//           //   ),
//           // ),
//           decoration: const BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage("assets/images/gold_bg.png"),
//               fit: BoxFit.cover, // fills all screens perfectly
//             ),
//           ),

//           child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//             stream: docRef.snapshots(),
//             builder: (context, snap) {
//               if (!snap.hasData) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               final d = snap.data!.data()!;
//               final g22 = d["gold22_1g"] ?? 0;
//               final g22p = d["gold22_8g"] ?? 0;
//               final g24 = d["gold24_1g"] ?? 0;
//               final silver = d["silver_1g"] ?? 0;
//               // 📈 PRICE CHANGE LOGIC24/2/2026
//               // final yesterday = LocalStorage.getYesterdayRates();

//               // double gold22Change = 0;

//               // if (yesterday != null) {
//               //   gold22Change = (g22 as num).toDouble() -
//               //       (yesterday['gold22'] as num).toDouble();
//               // }
//               // // ✅ SAVE TODAY RATES LOCALLY (Hive)24/2/2026
//               // final existing = LocalStorage.getTodayRates();

//               // if (existing == null) {
//               //   LocalStorage.saveTodayRates(
//               //     gold22: (g22 as num).toDouble(),
//               //     gold24: (g24 as num).toDouble(),
//               //     silver: (silver as num).toDouble(),
//               //   );

//               // }

//               final yesterday = LocalStorage.getYesterdayRates();

//               double gold22Change = 0;

//               if (yesterday != null) {
//                 gold22Change = (g22 as num).toDouble() -
//                     (yesterday['gold22'] as num).toDouble();
//               }

//               // ✅ Always save latest rate
//               LocalStorage.saveTodayRates(
//                 gold22: (g22 as num).toDouble(),
//                 gold24: (g24 as num).toDouble(),
//                 silver: (silver as num).toDouble(),
//               );
//               // 🧪 DEBUG – show all saved history in console
//               // print(LocalStorage.getAllRates());
//               final time = DateFormat("dd.MM.yyyy  hh:mm:ss a").format(_now);

//               return LayoutBuilder(
//                 builder: (context, c) {
//                   final gap = c.maxHeight * 0.014;
//                   final pad = c.maxWidth * 0.045;

//                   return SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: Center(
//                       child: ConstrainedBox(
//                         constraints: BoxConstraints(
//                           minHeight: c.maxHeight, // fills tall screens
//                           maxWidth: 520, // controls big devices
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.fromLTRB(
//                             pad,
//                             gap * 2,
//                             pad,
//                             gap * 2,
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 children: [
//                                   _Header(
//                                     refreshAngle: _refreshAngle,
//                                     onTap: _onRefreshPressed,
//                                   ),
//                                   SizedBox(height: gap),
//                                   Row(
//                                     children: [
//                                       const _LiveChip(),
//                                       const SizedBox(width: 10),
//                                       Expanded(
//                                         child: Text(
//                                           "ലൈവ് സമയം :  $time",
//                                           style: const TextStyle(
//                                             fontWeight: FontWeight.w800,
//                                             fontSize: 14,
//                                             color: Colors.black,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(height: gap),
//                                   FadeTransition(
//                                     opacity: _fadeAnim,
//                                     child: ScaleTransition(
//                                       scale: _scaleAnim,
//                                       child: Column(
//                                         children: [
//                                           //24/02/2026
//                                           if (yesterday != null)
//                                             Padding(
//                                               padding: const EdgeInsets.only(
//                                                   bottom: 8),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.center,
//                                                 children: [
//                                                   Icon(
//                                                     gold22Change >= 0
//                                                         ? Icons.arrow_upward
//                                                         : Icons.arrow_downward,
//                                                     color: gold22Change >= 0
//                                                         ? Colors.green
//                                                         : Colors.red,
//                                                     size: 18,
//                                                   ),
//                                                   const SizedBox(width: 6),
//                                                   Text(
//                                                     "₹ ${gold22Change.abs().toStringAsFixed(0)} today",
//                                                     style: TextStyle(
//                                                       color: gold22Change >= 0
//                                                           ? Colors.green
//                                                           : Colors.red,
//                                                       fontWeight:
//                                                           FontWeight.bold,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           _RateCard(
//                                             "22K Gold (91.6)",
//                                             "22 കാരറ്റ് സ്വർണ്ണം",
//                                             "ഒരു ഗ്രാം ( 1gm )",
//                                             "₹ ${_format(g22)}",
//                                             "ഒരു പവൻ ( 8gm )",
//                                             "₹ ${_format(g22p)}",
//                                           ),
//                                           SizedBox(height: gap),
//                                           _RateCard(
//                                             "18K Gold",
//                                             "18 കാരറ്റ് സ്വർണ്ണം",
//                                             "ഒരു ഗ്രാം ( 1gm )",
//                                             "₹ ${_format(g24)}",
//                                             "",
//                                             "",
//                                             single: true,
//                                           ),
//                                           SizedBox(height: gap),
//                                           _RateCard(
//                                             "Silver",
//                                             "വെള്ളി വില",
//                                             "ഒരു ഗ്രാം ( 1gm )",
//                                             "₹ ${_format(silver)}",
//                                             "",
//                                             "",
//                                             single: true,
//                                             silver: true,
//                                           ),
//                                           // Visibility(
//                                           //   visible: false, // 👈 hides from UI
//                                           //   maintainState: true,
//                                           //   maintainAnimation: true,
//                                           //   maintainSize: true,
//                                           //   child: SharePriceCard(
//                                           //     gold22: (g22 as num).toDouble(),
//                                           //     gold24: (g24 as num).toDouble(),
//                                           //     silver: (silver as num).toDouble(),
//                                           //   ),
//                                           // ),
//                                           // const SizedBox(height: 16),
//                                           // SharePriceCard(
//                                           //   gold22: (g22 as num).toDouble(),
//                                           //   gold24: (g24 as num).toDouble(),
//                                           //   silver: (silver as num).toDouble(),
//                                           // ),
//                                           Transform.translate(
//                                             offset: const Offset(-2000,
//                                                 0), // move far outside screen
//                                             child: RepaintBoundary(
//                                               key: shareCardKey,
//                                               child: SharePriceCard(
//                                                 gold22: (g22 as num).toDouble(),
//                                                 gold24: (g24 as num).toDouble(),
//                                                 silver:
//                                                     (silver as num).toDouble(),
//                                               ),
//                                             ),
//                                           ),
//                                           // 🔒 Hidden widget used only for sharing image (must stay rendered)
//                                           // Opacity(
//                                           //   opacity: 0,
//                                           //   child: SharePriceCard(
//                                           //     gold22: (g22 as num).toDouble(),
//                                           //     gold24: (g24 as num).toDouble(),
//                                           //     silver: (silver as num).toDouble(),
//                                           //   ),
//                                           // ),
//                                           // // 🔒 Hidden widget used only for sharing image
//                                           // Offstage(
//                                           //   offstage: true,
//                                           //   child: ShareService.shareWidget(
//                                           //     gold22: (g22 as num).toDouble(),
//                                           //     gold24: (g24 as num).toDouble(),
//                                           //     silver: (silver as num).toDouble(),
//                                           //   ),
//                                           // ),
//                                           //24/02/2026
//                                           // ElevatedButton(
//                                           //   onPressed: () {
//                                           //     Navigator.push(
//                                           //       context,
//                                           //       MaterialPageRoute(
//                                           //           builder: (_) =>
//                                           //               const HistoryPage()),
//                                           //     );
//                                           //   },
//                                           //   child:
//                                           //       const Text("View Price History"),
//                                           // ),
//                                           const SizedBox(height: 20),

//                                           // GestureDetector(
//                                           //   onTap: () {
//                                           //     Navigator.push(
//                                           //       context,
//                                           //       MaterialPageRoute(
//                                           //           builder: (_) =>
//                                           //               const HistoryPage()),
//                                           //     );
//                                           //   },
//                                           //   child: Container(
//                                           //     padding: const EdgeInsets.symmetric(
//                                           //         horizontal: 26, vertical: 14),
//                                           //     decoration: BoxDecoration(
//                                           //       borderRadius:
//                                           //           BorderRadius.circular(18),
//                                           //       gradient: const LinearGradient(
//                                           //         begin: Alignment.topLeft,
//                                           //         end: Alignment.bottomRight,
//                                           //         colors: [
//                                           //           Color(0xFF2F2619),
//                                           //           Color(0xFF1C1C1E),
//                                           //           Color(0xFF2A2A2F),
//                                           //         ],
//                                           //       ),
//                                           //       boxShadow: [
//                                           //         BoxShadow(
//                                           //           color: Colors.black
//                                           //               .withOpacity(.5),
//                                           //           blurRadius: 12,
//                                           //           offset: const Offset(0, 6),
//                                           //         ),
//                                           //       ],
//                                           //     ),
//                                           //     child: const Row(
//                                           //       mainAxisSize: MainAxisSize.min,
//                                           //       children: [
//                                           //         Icon(Icons.trending_up,
//                                           //             color: Color(0xFFD9A441)),
//                                           //         SizedBox(width: 8),
//                                           //         Text(
//                                           //           "View Price History",
//                                           //           style: TextStyle(
//                                           //             color: Colors.white,
//                                           //             fontWeight: FontWeight.bold,
//                                           //             fontSize: 15,
//                                           //           ),
//                                           //         ),
//                                           //       ],
//                                           //     ),
//                                           //   ),
//                                           // ),
//                                           // const SizedBox(height: 12),
//                                           // GestureDetector(
//                                           //   onTap: () {
//                                           //     Navigator.push(
//                                           //       context,
//                                           //       MaterialPageRoute(
//                                           //         builder: (_) =>
//                                           //             GoldCalculatorPage(
//                                           //           gold22:
//                                           //               (g22 as num).toDouble(),
//                                           //           gold24:
//                                           //               (g24 as num).toDouble(),
//                                           //         ),
//                                           //       ),
//                                           //     );
//                                           //   },
//                                           //   child: Container(
//                                           //     padding: const EdgeInsets.symmetric(
//                                           //         horizontal: 26, vertical: 14),
//                                           //     decoration: BoxDecoration(
//                                           //       borderRadius:
//                                           //           BorderRadius.circular(18),
//                                           //       gradient: const LinearGradient(
//                                           //         colors: [
//                                           //           Color(0xFF2F2619),
//                                           //           Color(0xFF1C1C1E),
//                                           //           Color(0xFF2A2A2F),
//                                           //         ],
//                                           //       ),
//                                           //     ),
//                                           //     child: const Text(
//                                           //       "Gold Calculator",
//                                           //       style: TextStyle(
//                                           //           color: Colors.white,
//                                           //           fontWeight: FontWeight.bold),
//                                           //     ),
//                                           //   ),
//                                           // ),
//                                           const SizedBox(height: 14),

//                                           Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.center,
//                                             children: [
//                                               // Calculator Button
//                                               GestureDetector(
//                                                 onTap: () {
//                                                   Navigator.push(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                       builder: (_) =>
//                                                           GoldCalculatorPage(
//                                                         gold22: (g22 as num)
//                                                             .toDouble(),
//                                                         gold24: (g24 as num)
//                                                             .toDouble(),
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                                 child: Container(
//                                                   padding:
//                                                       const EdgeInsets.all(14),
//                                                   decoration: BoxDecoration(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             18),
//                                                     gradient:
//                                                         const LinearGradient(
//                                                       colors: [
//                                                         Color(0xFF2F2619),
//                                                         Color(0xFF1C1C1E),
//                                                         Color(0xFF2A2A2F),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   child: const Icon(
//                                                     Icons.calculate,
//                                                     color: Colors.white,
//                                                     size: 26,
//                                                   ),
//                                                 ),
//                                               ),

//                                               const SizedBox(width: 14),

//                                               // Share Button
//                                               GestureDetector(
//                                                 behavior:
//                                                     HitTestBehavior.opaque,
//                                                 // onTap: () async {
//                                                 //   await ShareService.share();
//                                                 // },
//                                                 onTap: () async {
//                                                   await Future.delayed(
//                                                       const Duration(
//                                                           milliseconds: 100));
//                                                   final imageBytes =
//                                                       await captureCard();
//                                                   await shareImage(imageBytes);
//                                                 },
//                                                 child: Container(
//                                                   padding:
//                                                       const EdgeInsets.all(14),
//                                                   decoration: BoxDecoration(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             18),
//                                                     gradient:
//                                                         const LinearGradient(
//                                                       colors: [
//                                                         Color(0xFF2F2619),
//                                                         Color(0xFF1C1C1E),
//                                                         Color(0xFF2A2A2F),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   child: const Icon(
//                                                     Icons.share_rounded,
//                                                     color: Color(0xFFD9A441),
//                                                     size: 26,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           )
//                                           // GestureDetector(
//                                           //   onTap: () async {
//                                           //     await ShareService.sharePrice(
//                                           //       context,
//                                           //       gold22: (g22 as num).toDouble(),
//                                           //       gold24: (g24 as num).toDouble(),
//                                           //     );
//                                           //   },
//                                           //   child: Container(
//                                           //     padding: const EdgeInsets.symmetric(
//                                           //         horizontal: 26, vertical: 14),
//                                           //     decoration: BoxDecoration(
//                                           //       borderRadius:
//                                           //           BorderRadius.circular(18),
//                                           //       gradient: const LinearGradient(
//                                           //         colors: [
//                                           //           Color(0xFF2F2619),
//                                           //           Color(0xFF1C1C1E),
//                                           //           Color(0xFF2A2A2F),
//                                           //         ],
//                                           //       ),
//                                           //     ),
//                                           //     child: const Text(
//                                           //       "Share Today’s Price 📤",
//                                           //       style: TextStyle(
//                                           //           color: Colors.white,
//                                           //           fontWeight: FontWeight.bold),
//                                           //     ),
//                                           //   ),
//                                           // ),
//                                           // const SizedBox(height: 14),

//                                           // GestureDetector(
//                                           //   behavior: HitTestBehavior.opaque,
//                                           //   onTap: () async {
//                                           //     await ShareService.share();
//                                           //   },
//                                           //   child: Container(
//                                           //     width: double.infinity,
//                                           //     padding: const EdgeInsets.symmetric(
//                                           //         vertical: 16),
//                                           //     decoration: BoxDecoration(
//                                           //       borderRadius:
//                                           //           BorderRadius.circular(18),
//                                           //       gradient: const LinearGradient(
//                                           //         begin: Alignment.topLeft,
//                                           //         end: Alignment.bottomRight,
//                                           //         colors: [
//                                           //           Color(0xFF2F2619),
//                                           //           Color(0xFF1C1C1E),
//                                           //           Color(0xFF2A2A2F),
//                                           //         ],
//                                           //       ),
//                                           //       boxShadow: [
//                                           //         BoxShadow(
//                                           //           color: Colors.black
//                                           //               .withOpacity(.45),
//                                           //           blurRadius: 10,
//                                           //           offset: const Offset(0, 5),
//                                           //         )
//                                           //       ],
//                                           //     ),
//                                           //     child: const Row(
//                                           //       mainAxisAlignment:
//                                           //           MainAxisAlignment.center,
//                                           //       children: [
//                                           //         Icon(Icons.share_rounded,
//                                           //             color: Color(0xFFD9A441)),
//                                           //         SizedBox(width: 10),
//                                           //         Text(
//                                           //           "Share Today’s Price",
//                                           //           style: TextStyle(
//                                           //             color: Colors.white,
//                                           //             fontWeight: FontWeight.bold,
//                                           //             fontSize: 15,
//                                           //           ),
//                                           //         ),
//                                           //       ],
//                                           //     ),
//                                           //   ),
//                                           // ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),

//                               // ✅ always sticks nicely without gaps
//                               _Bottom(
//                                 onTap: _onRefreshPressed,
//                                 rotation: _refreshAngle,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     ));
//   }
// }

// class _Header extends StatelessWidget {
//   final VoidCallback onTap;
//   final double refreshAngle;

//   const _Header({required this.onTap, required this.refreshAngle});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(top: 30),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         gradient: const LinearGradient(
//           colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
//         ),
//       ),
//       child: Row(
//         children: [
//           const CircleAvatar(
//             backgroundColor: Color(0xFFF0C15A),
//             child: Text(
//               "₹",
//               style: TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "All Kerala Gold Rate Live",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   "ഇന്നത്തെ സ്വർണ്ണ വില • Live Update",
//                   style: TextStyle(color: Colors.white70, fontSize: 12),
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: onTap,
//             child: AnimatedRotation(
//               turns: refreshAngle,
//               duration: const Duration(milliseconds: 400),
//               curve: Curves.easeInOut,
//               child: Container(
//                 width: 44,
//                 height: 44,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: Colors.white.withOpacity(0.08),
//                 ),
//                 child: const Center(
//                   child: Icon(
//                     Icons.refresh_rounded,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _LiveChip extends StatelessWidget {
//   const _LiveChip();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: const Row(
//         children: [
//           Icon(Icons.circle, size: 8, color: Colors.red),
//           SizedBox(width: 6),
//           Text(
//             "LIVE",
//             style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _RateCard extends StatelessWidget {
//   final String t, s, l1, v1, l2, v2;
//   final bool single;
//   final bool silver;

//   const _RateCard(
//     this.t,
//     this.s,
//     this.l1,
//     this.v1,
//     this.l2,
//     this.v2, {
//     this.single = false,
//     this.silver = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: silver
//               ? [Color(0xFF3B3B42), Color(0xFF2A2A30)]
//               : [
//                   Color(0xFF2F2619),
//                   Color(0xFF1C1C1E),
//                   Color(0xFF2A2A2F),
//                   // Color(0xFF4B3C26),
//                   // warm gold brown (top glow)
//                   // deep shadow gold
//                   // dark base
//                   // soft charcoal highlight
//                 ],
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             t,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(s, style: const TextStyle(color: Colors.white70)),
//           const SizedBox(height: 10),
//           _tile(l1, v1),
//           if (!single) ...[const SizedBox(height: 10), _tile(l2, v2)],
//         ],
//       ),
//     );
//   }

//   // Widget _tile(String l, String v) => Container(
//   //       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//   //       decoration: BoxDecoration(
//   //         color: Colors.white.withOpacity(.08),
//   //         borderRadius: BorderRadius.circular(14),
//   //       ),
//   //       child: Row(
//   //         children: [
//   //           Expanded(
//   //               child: Text(l, style: const TextStyle(color: Colors.white))),
//   //           Text(v,
//   //               style: const TextStyle(
//   //                   color: Color(0xFFE0B54B), fontWeight: FontWeight.bold)),
//   //         ],
//   //       ),
//   //     );
//   Widget _tile(String l, String v) => Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(.08),
//           borderRadius: BorderRadius.circular(14),

//           // ✅ BORDER COLOR BASED ON CARD TYPE
//           border: Border.all(
//             color: silver
//                 ? const Color(0xFFBFC3C7) // 🩶 Silver border
//                 : const Color(0xFFD9A441), // 🟡 Gold border
//             width: 1.1,
//           ),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(l, style: const TextStyle(color: Colors.white)),
//             ),
//             // Text(
//             //   v,
//             //   style: TextStyle(
//             //     color: silver
//             //         ? const Color(0xFFE0E0E0) // silver value
//             //         : const Color(0xFFE0B54B), // gold value
//             //     fontWeight: FontWeight.bold,
//             //   ),
//             // ),
//             Text(
//               v,
//               style: TextStyle(
//                 color: silver
//                     ? const Color(0xFFDADADA) // silver price
//                     : const Color.fromARGB(
//                         255, 255, 231, 183), // premium gold price
//                 fontWeight: FontWeight.w700,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       );
// }

// // class _Bottom extends StatelessWidget {
// //   final VoidCallback onTap;
// //   const _Bottom({required this.onTap});
// class _Bottom extends StatelessWidget {
//   final VoidCallback onTap;
//   final double rotation;

//   const _Bottom({required this.onTap, required this.rotation});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Column(
//             children: [
//               Text(
//                 "For Latest Price",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               Text("പുതിയ വില", style: TextStyle(color: Colors.black)),
//               Text("അറിയാൻ", style: TextStyle(color: Colors.black)),
//             ],
//           ),
//         ),
//         // GestureDetector(
//         //   onTap: onTap,
//         //   child: Container(
//         //     padding: const EdgeInsets.all(18),
//         //     decoration: BoxDecoration(
//         //       borderRadius: BorderRadius.circular(18),
//         //       gradient: const LinearGradient(
//         //         colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
//         //       ),
//         //     ),
//         //     child: const Icon(Icons.refresh_rounded,
//         //         color: Colors.white, size: 32),
//         //   ),
//         // ),
//         GestureDetector(
//           onTap: onTap,
//           child: AnimatedRotation(
//             turns: rotation, // ✅ use passed value (NOT _refreshAngle)
//             duration: const Duration(milliseconds: 500),
//             curve: Curves.easeInOut,
//             child: Container(
//               padding: const EdgeInsets.all(18),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(18),
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
//                 ),
//               ),
//               child: const Icon(
//                 Icons.refresh_rounded,
//                 color: Colors.white,
//                 size: 32,
//               ),
//             ),
//           ),
//         ),

//         const Expanded(
//           child: Column(
//             children: [
//               Text(
//                 "Press",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               Text("അമർത്തുക", style: TextStyle(color: Colors.black)),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import '../../../utils/update_checker.dart';
import '../../../data/local_storage.dart';
import '../../../features/history/history_page.dart';
import '../../calculator/gold_calculator_page.dart';
import '../../../services/local_alert_service.dart';
import '../../../services/share_service.dart';
import '../../../widgets/share_price_card.dart';
import 'dart:ui';
import 'dart:typed_data';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/rendering.dart';
import '../../../widgets/banner_ad_widget.dart';
import '../../../services/ad_service.dart';
import 'dart:io';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  double _refreshAngle = 0;
  final GlobalKey shareCardKey = GlobalKey();

// ✅ ADD THESE (for live share values)
  double currentGold22 = 0;
  double currentGold24 = 0;
  double currentSilver = 0;
  bool get showAds => Platform.isAndroid;

  late AnimationController _rateAnimController;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;
  late Timer _clockTimer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    //24/02/2026
    LocalAlertService.scheduleDailyAlert();
    if (showAds) {
      AdService.loadInterstitial();
    }
    _rateAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnim = Tween(begin: 1.0, end: 1.025).animate(_rateAnimController);
    _fadeAnim = Tween(begin: 1.0, end: 0.96).animate(_rateAnimController);

    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      UpdateChecker.checkForUpdate(context);
    });
  }

  void _onRefreshPressed() {
    setState(() => _refreshAngle += 1);
    _rateAnimController.forward(from: 0).then((_) {
      _rateAnimController.reverse();
    });
    if (showAds) {
      AdService.showInterstitial();
    }
  }

  String _format(num n) => NumberFormat("#,##0", "en_IN").format(n);

  Future<Uint8List> captureCard() async {
    await Future.delayed(const Duration(milliseconds: 150));

    final boundary = shareCardKey.currentContext!.findRenderObject()
        as RenderRepaintBoundary;

    final image = await boundary.toImage(pixelRatio: 4);
    final byteData = await image.toByteData(format: ImageByteFormat.png);

    return byteData!.buffer.asUint8List();
  }

  Future<void> shareImage(Uint8List bytes) async {
    final directory = await getTemporaryDirectory();
    final imagePath = '${directory.path}/gold_price.png';

    File file = File(imagePath);
    await file.writeAsBytes(bytes);

    await Share.shareXFiles(
      [XFile(imagePath)],
      text: "📊 Today's Gold Price - All Kerala Gold Rate Live\n\n"
          "Check today's gold & silver price instantly.\n\n"
          "📲 Download the app:\n"
          "https://play.google.com/store/apps/details?id=com.aibeta.gold_rate_app",
    );
  }

  void _showPremiumDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: const Color(0xFF1C1C1E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.workspace_premium,
                  color: Colors.amber,
                  size: 48,
                ),
                const SizedBox(height: 12),
                const Text(
                  "Remove Ads",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Enjoy the app without ads.",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 30,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFD9A441),
                        Color(0xFFB8860B),
                      ],
                    ),
                  ),
                  child: const Text(
                    "₹49 Remove Ads",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Maybe Later",
                    style: TextStyle(color: Colors.white70),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final docRef = FirebaseFirestore.instance.collection("rates").doc("today");
    return Scaffold(
      body: Stack(
        children: [
          /// MAIN UI
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/gold_bg.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
              stream: docRef.snapshots(),
              builder: (context, snap) {
                if (!snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final d = snap.data!.data()!;
                final g22 = d["gold22_1g"] ?? 0;
                final g22p = d["gold22_8g"] ?? 0;
                final g24 = d["gold24_1g"] ?? 0;
                final silver = d["silver_1g"] ?? 0;

                // ✅ STORE LIVE VALUES FOR SHARE
                currentGold22 = (g22 as num).toDouble();
                currentGold24 = (g24 as num).toDouble();
                currentSilver = (silver as num).toDouble();

                final yesterday = LocalStorage.getYesterdayRates();

                double gold22Change = 0;

                if (yesterday != null) {
                  gold22Change = (g22 as num).toDouble() -
                      (yesterday['gold22'] as num).toDouble();
                }

                LocalStorage.saveTodayRates(
                  gold22: (g22 as num).toDouble(),
                  gold24: (g24 as num).toDouble(),
                  silver: (silver as num).toDouble(),
                );

                final time = DateFormat("dd.MM.yyyy  hh:mm:ss a").format(_now);

                return LayoutBuilder(
                  builder: (context, c) {
                    final gap = c.maxHeight * 0.014;
                    final pad = c.maxWidth * 0.045;

                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: c.maxHeight,
                            maxWidth: 520,
                          ),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              pad,
                              gap * 2,
                              pad,
                              gap * 2,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                /// TOP SECTION
                                Column(
                                  children: [
                                    _Header(
                                      refreshAngle: _refreshAngle,
                                      onTap: _onRefreshPressed,
                                    ),
                                    SizedBox(height: gap),
                                    Row(
                                      children: [
                                        const _LiveChip(),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            "ലൈവ് സമയം :  $time",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: gap),
                                    FadeTransition(
                                      opacity: _fadeAnim,
                                      child: ScaleTransition(
                                        scale: _scaleAnim,
                                        child: Column(
                                          children: [
                                            // if (yesterday != null)
                                            //   Padding(
                                            //     padding: const EdgeInsets.only(
                                            //         bottom: 8),
                                            //     child: Row(
                                            //       mainAxisAlignment:
                                            //           MainAxisAlignment.center,
                                            //       children: [
                                            //         Icon(
                                            //           gold22Change >= 0
                                            //               ? Icons.arrow_upward
                                            //               : Icons
                                            //                   .arrow_downward,
                                            //           color: gold22Change >= 0
                                            //               ? Colors.green
                                            //               : Colors.red,
                                            //           size: 18,
                                            //         ),
                                            //         const SizedBox(width: 6),
                                            //         Text(
                                            //           "₹ ${gold22Change.abs().toStringAsFixed(0)} today",
                                            //           style: TextStyle(
                                            //             color: gold22Change >= 0
                                            //                 ? Colors.green
                                            //                 : Colors.red,
                                            //             fontWeight:
                                            //                 FontWeight.bold,
                                            //           ),
                                            //         ),
                                            //       ],
                                            //     ),
                                            //   ),

                                            _RateCard(
                                              "22K Gold (91.6)",
                                              "22 കാരറ്റ് സ്വർണ്ണം",
                                              "ഒരു ഗ്രാം ( 1gm )",
                                              "₹ ${_format(g22)}",
                                              "ഒരു പവൻ ( 8gm )",
                                              "₹ ${_format(g22p)}",
                                            ),

                                            SizedBox(height: gap),

                                            _RateCard(
                                              "18K Gold",
                                              "18 കാരറ്റ് സ്വർണ്ണം",
                                              "ഒരു ഗ്രാം ( 1gm )",
                                              "₹ ${_format(g24)}",
                                              "",
                                              "",
                                              single: true,
                                            ),

                                            SizedBox(height: gap),

                                            _RateCard(
                                              "Silver",
                                              "വെള്ളി വില",
                                              "ഒരു ഗ്രാം ( 1gm )",
                                              "₹ ${_format(silver)}",
                                              "",
                                              "",
                                              single: true,
                                              silver: true,
                                            ),

                                            const SizedBox(height: 20),

                                            // /// CALCULATOR + SHARE BUTTONS
                                            // Row(
                                            //   mainAxisAlignment:
                                            //       MainAxisAlignment.center,
                                            //   children: [
                                            //     GestureDetector(
                                            //       onTap: () async {
                                            //         // show interstitial ad
                                            //         AdService
                                            //             .showInterstitial();

                                            //         await Future.delayed(
                                            //             const Duration(
                                            //                 milliseconds: 300));

                                            //         Navigator.push(
                                            //           context,
                                            //           MaterialPageRoute(
                                            //             builder: (_) =>
                                            //                 GoldCalculatorPage(
                                            //               gold22: (g22 as num)
                                            //                   .toDouble(),
                                            //               gold24: (g24 as num)
                                            //                   .toDouble(),
                                            //             ),
                                            //           ),
                                            //         );
                                            //       },
                                            //       child: Container(
                                            //         padding:
                                            //             const EdgeInsets.all(
                                            //                 14),
                                            //         decoration: BoxDecoration(
                                            //           borderRadius:
                                            //               BorderRadius.circular(
                                            //                   18),
                                            //           gradient:
                                            //               const LinearGradient(
                                            //             colors: [
                                            //               Color(0xFF2F2619),
                                            //               Color(0xFF1C1C1E),
                                            //               Color(0xFF2A2A2F),
                                            //             ],
                                            //           ),
                                            //         ),
                                            //         child: const Icon(
                                            //           Icons.calculate,
                                            //           color: Colors.white,
                                            //           size: 26,
                                            //         ),
                                            //       ),
                                            //     ),
                                            //     const SizedBox(width: 14),
                                            //     GestureDetector(
                                            //       behavior:
                                            //           HitTestBehavior.opaque,
                                            //       onTap: () async {
                                            //         final imageBytes =
                                            //             await captureCard();
                                            //         await shareImage(
                                            //             imageBytes);
                                            //       },
                                            //       child: Container(
                                            //         padding:
                                            //             const EdgeInsets.all(
                                            //                 14),
                                            //         decoration: BoxDecoration(
                                            //           borderRadius:
                                            //               BorderRadius.circular(
                                            //                   18),
                                            //           gradient:
                                            //               const LinearGradient(
                                            //             colors: [
                                            //               Color(0xFF2F2619),
                                            //               Color(0xFF1C1C1E),
                                            //               Color(0xFF2A2A2F),
                                            //             ],
                                            //           ),
                                            //         ),
                                            //         child: const Icon(
                                            //           Icons.share_rounded,
                                            //           color: Color(0xFFD9A441),
                                            //           size: 26,
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ],
                                            // ),
                                            /// CALCULATOR + SHARE + PREMIUM ICONS
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                /// Calculator Icon
                                                GestureDetector(
                                                  onTap: () async {
                                                    // Show interstitial ad
                                                    if (showAds) {
                                                      AdService
                                                          .showInterstitial();
                                                    }

                                                    await Future.delayed(
                                                        const Duration(
                                                            milliseconds: 300));

                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (_) =>
                                                            GoldCalculatorPage(
                                                          gold22: (g22 as num)
                                                              .toDouble(),
                                                          gold24: (g24 as num)
                                                              .toDouble(),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            14),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              18),
                                                      gradient:
                                                          const LinearGradient(
                                                        colors: [
                                                          Color(0xFF2F2619),
                                                          Color(0xFF1C1C1E),
                                                          Color(0xFF2A2A2F),
                                                        ],
                                                      ),
                                                    ),
                                                    child: const Icon(
                                                      Icons.calculate,
                                                      color: Colors.white,
                                                      size: 26,
                                                    ),
                                                  ),
                                                ),

                                                const SizedBox(width: 14),

                                                // /// Share Icon
                                                // GestureDetector(
                                                //   behavior:
                                                //       HitTestBehavior.opaque,
                                                //   onTap: () async {
                                                //     final imageBytes =
                                                //         await captureCard();
                                                //     await shareImage(
                                                //         imageBytes);
                                                //   },
                                                //   child: Container(
                                                //     padding:
                                                //         const EdgeInsets.all(
                                                //             14),
                                                //     decoration: BoxDecoration(
                                                //       borderRadius:
                                                //           BorderRadius.circular(
                                                //               18),
                                                //       gradient:
                                                //           const LinearGradient(
                                                //         colors: [
                                                //           Color(0xFF2F2619),
                                                //           Color(0xFF1C1C1E),
                                                //           Color(0xFF2A2A2F),
                                                //         ],
                                                //       ),
                                                //     ),
                                                //     child: const Icon(
                                                //       Icons.share_rounded,
                                                //       color: Color(0xFFD9A441),
                                                //       size: 26,
                                                //     ),
                                                //   ),
                                                // ),
                                                /// Share Icon
                                                GestureDetector(
                                                  behavior:
                                                      HitTestBehavior.opaque,
                                                  onTap: () async {
                                                    await ShareService.share(
                                                      repaintKey: shareCardKey,
                                                    );
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            14),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              18),
                                                      gradient:
                                                          const LinearGradient(
                                                        colors: [
                                                          Color(0xFF2F2619),
                                                          Color(0xFF1C1C1E),
                                                          Color(0xFF2A2A2F),
                                                        ],
                                                      ),
                                                    ),
                                                    child: const Icon(
                                                      Icons.share_rounded,
                                                      color: Color(0xFFD9A441),
                                                      size: 26,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 14),

                                                /// Premium Icon
                                                GestureDetector(
                                                  onTap: () {
                                                    _showPremiumDialog();
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            14),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              18),
                                                      gradient:
                                                          const LinearGradient(
                                                        colors: [
                                                          Color(0xFF2F2619),
                                                          Color(0xFF1C1C1E),
                                                          Color(0xFF2A2A2F),
                                                        ],
                                                      ),
                                                    ),
                                                    child: const Icon(
                                                      Icons.workspace_premium,
                                                      color: Colors.amber,
                                                      size: 26,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                _Bottom(
                                  onTap: _onRefreshPressed,
                                  rotation: _refreshAngle,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          /// HIDDEN SHARE CARD (no layout space)
          Positioned(
            left: -9999,
            top: 0,
            child: RepaintBoundary(
              key: shareCardKey,
              child: SharePriceCard(
                gold22: currentGold22,
                gold24: currentGold24,
                silver: currentSilver,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: showAds ? const BannerAdWidget() : null,
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onTap;
  final double refreshAngle;

  const _Header({required this.onTap, required this.refreshAngle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFF0C15A),
            child: Text(
              "₹",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "All Kerala Gold Rate Live",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "ഇന്നത്തെ സ്വർണ്ണ വില • Live Update",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: AnimatedRotation(
              turns: refreshAngle,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white.withOpacity(0.08),
                ),
                child: const Center(
                  child: Icon(
                    Icons.refresh_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveChip extends StatelessWidget {
  const _LiveChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        children: [
          Icon(Icons.circle, size: 8, color: Colors.red),
          SizedBox(width: 6),
          Text(
            "LIVE",
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _RateCard extends StatelessWidget {
  final String t, s, l1, v1, l2, v2;
  final bool single;
  final bool silver;

  const _RateCard(
    this.t,
    this.s,
    this.l1,
    this.v1,
    this.l2,
    this.v2, {
    this.single = false,
    this.silver = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: silver
              ? [Color(0xFF3B3B42), Color(0xFF2A2A30)]
              : [
                  Color(0xFF2F2619),
                  Color(0xFF1C1C1E),
                  Color(0xFF2A2A2F),
                  // Color(0xFF4B3C26),
                  // warm gold brown (top glow)
                  // deep shadow gold
                  // dark base
                  // soft charcoal highlight
                ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(s, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 10),
          _tile(l1, v1),
          if (!single) ...[const SizedBox(height: 10), _tile(l2, v2)],
        ],
      ),
    );
  }

  // Widget _tile(String l, String v) => Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  //       decoration: BoxDecoration(
  //         color: Colors.white.withOpacity(.08),
  //         borderRadius: BorderRadius.circular(14),
  //       ),
  //       child: Row(
  //         children: [
  //           Expanded(
  //               child: Text(l, style: const TextStyle(color: Colors.white))),
  //           Text(v,
  //               style: const TextStyle(
  //                   color: Color(0xFFE0B54B), fontWeight: FontWeight.bold)),
  //         ],
  //       ),
  //     );
  Widget _tile(String l, String v) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.08),
          borderRadius: BorderRadius.circular(14),

          // ✅ BORDER COLOR BASED ON CARD TYPE
          border: Border.all(
            color: silver
                ? const Color(0xFFBFC3C7) // 🩶 Silver border
                : const Color(0xFFD9A441), // 🟡 Gold border
            width: 1.1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(l, style: const TextStyle(color: Colors.white)),
            ),
            // Text(
            //   v,
            //   style: TextStyle(
            //     color: silver
            //         ? const Color(0xFFE0E0E0) // silver value
            //         : const Color(0xFFE0B54B), // gold value
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            Text(
              v,
              style: TextStyle(
                color: silver
                    ? const Color(0xFFDADADA) // silver price
                    : const Color.fromARGB(
                        255, 255, 231, 183), // premium gold price
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
}

// class _Bottom extends StatelessWidget {
//   final VoidCallback onTap;
//   const _Bottom({required this.onTap});
class _Bottom extends StatelessWidget {
  final VoidCallback onTap;
  final double rotation;

  const _Bottom({required this.onTap, required this.rotation});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            children: [
              Text(
                "For Latest Price",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text("പുതിയ വില", style: TextStyle(color: Colors.black)),
              Text("അറിയാൻ", style: TextStyle(color: Colors.black)),
            ],
          ),
        ),
        // GestureDetector(
        //   onTap: onTap,
        //   child: Container(
        //     padding: const EdgeInsets.all(18),
        //     decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(18),
        //       gradient: const LinearGradient(
        //         colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
        //       ),
        //     ),
        //     child: const Icon(Icons.refresh_rounded,
        //         color: Colors.white, size: 32),
        //   ),
        // ),
        GestureDetector(
          onTap: onTap,
          child: AnimatedRotation(
            turns: rotation, // ✅ use passed value (NOT _refreshAngle)
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1C1C1F), Color(0xFF2B2B30)],
                ),
              ),
              child: const Icon(
                Icons.refresh_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
        ),

        const Expanded(
          child: Column(
            children: [
              Text(
                "Press",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text("അമർത്തുക", style: TextStyle(color: Colors.black)),
            ],
          ),
        ),
      ],
    );
  }
}
