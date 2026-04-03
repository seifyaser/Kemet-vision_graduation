import 'package:flutter/material.dart';
import 'package:kemetvision/core/utils/CashedImageNetwork.dart';
import 'package:kemetvision/core/utils/ImageSliderWithIndicator.dart';

class PlaceDetailsPage extends StatefulWidget {
  final String title;
  final List<dynamic> images;
  final String description;
  final String city;
  final void Function()? onTap;

  const PlaceDetailsPage({
    super.key,
    required this.title,
    required this.images,
    required this.description,
    required this.city,
    required this.onTap,
  });

  @override
  State<PlaceDetailsPage> createState() => _PlaceDetailsPageState();
}

class _PlaceDetailsPageState extends State<PlaceDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffffef9),

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: const Color(0xfffffef9),
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            const SizedBox(height: 10),

            ImageSliderWithIndicator(
              images: widget.images.map((e) => e.toString()).toList(),
            ),

            const SizedBox(height: 20),

            /// ===== About =====
            const Text(
              "About:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black),
                color: Colors.white,
              ),
              child: Text(
                widget.description.trim().isNotEmpty
                    ? widget.description.trim()
                    : "No description available.",
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      color: Colors.black87),
                  const SizedBox(width: 8),
                  const Text(
                    "Location",
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  const Spacer(),
                  Text(
                    widget.city,
                    style:
                        const TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// ===== Button =====
            Center(
              child: ElevatedButton(
                onPressed: widget.onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff6d5d26),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Show Location",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.location_on, color: Colors.white),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 150),
          ],
        ),
      ),
    );
  }
}
