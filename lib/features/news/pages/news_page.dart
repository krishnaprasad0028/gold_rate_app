import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7E2A7),

      // ✅ Simple AppBar (fast & clean)
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1F),
        elevation: 0,
        title: const Text(
          "Gold News",
          style: TextStyle(
            fontFamily: "Poppins",
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("news")
            .where("active", isEqualTo: true)
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Something went wrong",
                style: TextStyle(fontFamily: "Poppins"),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No news available",
                style: TextStyle(
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          }

          return ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(14),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final doc = snapshot.data!.docs[index];
              final data = doc.data() as Map<String, dynamic>;

              final Timestamp ts = data["createdAt"];
              final DateTime date = ts.toDate();

              return _NewsCard(
                title: data["title"] ?? "",
                titleMl: data["title_ml"] ?? "",
                description: data["description"] ?? "",
                descriptionMl: data["description_ml"] ?? "",
                dateText: DateFormat("dd MMM yyyy, hh:mm a").format(date),
              );
            },
          );
        },
      ),
    );
  }
}

// --------------------------------------------------
// NEWS CARD (Premium + Lightweight)
// --------------------------------------------------

class _NewsCard extends StatelessWidget {
  final String title;
  final String titleMl;
  final String description;
  final String descriptionMl;
  final String dateText;

  const _NewsCard({
    required this.title,
    required this.titleMl,
    required this.description,
    required this.descriptionMl,
    required this.dateText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1C1C1F),
            Color(0xFF2A2A2F),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // English title
          Text(
            title,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 4),

          // Malayalam title
          Text(
            titleMl,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 10),

          // English description
          Text(
            description,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 14,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 6),

          // Malayalam description
          Text(
            descriptionMl,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 13,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 12),

          // Date
          Row(
            children: [
              const Icon(
                Icons.schedule_rounded,
                size: 14,
                color: Colors.white60,
              ),
              const SizedBox(width: 6),
              Text(
                dateText,
                style: const TextStyle(
                  fontFamily: "Poppins",
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.white60,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
