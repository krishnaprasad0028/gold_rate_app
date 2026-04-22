// import 'package:flutter/material.dart';
// import '../../../widgets/banner_ad_widget.dart';

// class GoldCalculatorPage extends StatefulWidget {
//   final double gold22;
//   final double gold24;

//   const GoldCalculatorPage({
//     super.key,
//     required this.gold22,
//     required this.gold24,
//   });

//   @override
//   State<GoldCalculatorPage> createState() => _GoldCalculatorPageState();
// }

// class _GoldCalculatorPageState extends State<GoldCalculatorPage> {
//   final TextEditingController _controller = TextEditingController();

//   double result22 = 0;
//   double result24 = 0;

//   void calculate() {
//     final grams = double.tryParse(_controller.text) ?? 0;

//     setState(() {
//       result22 = grams * widget.gold22;
//       result24 = grams * widget.gold24;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage("assets/images/gold_bg.png"),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 /// 🔙 HEADER
//                 Row(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(14),
//                         gradient: const LinearGradient(
//                           colors: [
//                             Color(0xFF2F2619),
//                             Color(0xFF1C1C1E),
//                             Color(0xFF2A2A2F),
//                           ],
//                         ),
//                       ),
//                       child: IconButton(
//                         icon: const Icon(Icons.arrow_back, color: Colors.white),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     const Text(
//                       "Gold Calculator",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const BannerAdWidget(),
//                   ],
//                 ),

//                 const SizedBox(height: 25),

//                 /// INPUT
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20),
//                     gradient: const LinearGradient(
//                       colors: [
//                         Color(0xFF2F2619),
//                         Color(0xFF1C1C1E),
//                         Color(0xFF2A2A2F),
//                       ],
//                     ),
//                   ),
//                   child: TextField(
//                     controller: _controller,
//                     keyboardType: TextInputType.number,
//                     style: const TextStyle(color: Colors.white),
//                     decoration: const InputDecoration(
//                       hintText: "Enter grams",
//                       hintStyle: TextStyle(color: Colors.white54),
//                       border: InputBorder.none,
//                     ),
//                     onChanged: (_) => calculate(),
//                   ),
//                 ),

//                 const SizedBox(height: 25),

//                 /// RESULTS
//                 _resultCard("22K Gold Price", result22),
//                 const SizedBox(height: 12),
//                 _resultCard("24K Gold Price", result24),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _resultCard(String title, double value) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         gradient: const LinearGradient(
//           colors: [
//             Color(0xFF2F2619),
//             Color(0xFF1C1C1E),
//             Color(0xFF2A2A2F),
//           ],
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style: const TextStyle(color: Colors.white70, fontSize: 13)),
//           const SizedBox(height: 6),
//           Text(
//             "₹ ${value.toStringAsFixed(0)}",
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../../widgets/banner_ad_widget.dart';

class GoldCalculatorPage extends StatefulWidget {
  final double gold22;
  final double gold24;

  const GoldCalculatorPage({
    super.key,
    required this.gold22,
    required this.gold24,
  });

  @override
  State<GoldCalculatorPage> createState() => _GoldCalculatorPageState();
}

class _GoldCalculatorPageState extends State<GoldCalculatorPage> {
  final TextEditingController _controller = TextEditingController();

  double result22 = 0;
  double result24 = 0;

  void calculate() {
    final grams = double.tryParse(_controller.text) ?? 0;

    setState(() {
      result22 = grams * widget.gold22;
      result24 = grams * widget.gold24;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return Scaffold(
      bottomNavigationBar: const BannerAdWidget(), // ✅ Banner fixed at bottom
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/gold_bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screen.width * 0.05,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF2F2619),
                            Color(0xFF1C1C1E),
                            Color(0xFF2A2A2F),
                          ],
                        ),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Gold Calculator",
                      style: TextStyle(
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: screen.height * 0.04),

                /// INPUT FIELD
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF2F2619),
                        Color(0xFF1C1C1E),
                        Color(0xFF2A2A2F),
                      ],
                    ),
                  ),
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: "Enter grams",
                      hintStyle: TextStyle(color: Colors.white54),
                      border: InputBorder.none,
                    ),
                    onChanged: (_) => calculate(),
                  ),
                ),

                SizedBox(height: screen.height * 0.04),

                /// RESULTS
                _resultCard("22K Gold Price", result22),

                const SizedBox(height: 14),

                _resultCard("18K Gold Price", result24),

                const Spacer(), // pushes content up
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _resultCard(String title, double value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2F2619),
            Color(0xFF1C1C1E),
            Color(0xFF2A2A2F),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            "₹ ${value.toStringAsFixed(0)}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
