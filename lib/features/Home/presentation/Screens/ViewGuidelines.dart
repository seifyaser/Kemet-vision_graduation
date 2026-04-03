import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kemetvision/core/routes/app_router.dart';
import 'package:kemetvision/core/utils/CashedImageNetwork.dart';
import 'package:kemetvision/core/utils/CustomShimmerEffect.dart';
import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';
import 'package:kemetvision/features/Home/presentation/widgets/GuideLineItem.dart';
import 'package:url_launcher/url_launcher.dart';

class ViewGuideLines extends StatefulWidget {
  final HomeTouristPlaceInstructions instruction;

  const ViewGuideLines({
    super.key,
    required this.instruction,
  });

  @override
  State<ViewGuideLines> createState() => _ViewGuideLinesState();
}

class _ViewGuideLinesState extends State<ViewGuideLines> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    /// Skeleton مرة واحدة فقط
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final instruction = widget.instruction;

    return Scaffold(
      backgroundColor: const Color(0xfffffef9),

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
        title: Text(instruction.place),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),

      body: ListView(
        cacheExtent: 1000.0, // to cache all content while scrolling
        padding: const EdgeInsets.all(16),
        children: [
          /// ===== IMAGE (خارج Skeleton) =====
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CustomCachedImage(
              imageUrl: instruction.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          /// ===== CONTENT WITH SKELETON =====
          CustomSkeletonizer(
            enabled: _isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Important Guidelines",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black54),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: instruction.instructions.isNotEmpty
                        ? instruction.instructions
                            .map(
                              (item) => GuidelineItem(text: item),
                            )
                            .toList()
                        : const [
                            GuidelineItem(
                              text: "No guidelines available.",
                            ),
                          ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "🔗 Source:",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black54),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () async {
                      final Uri url = Uri.parse(instruction.source);
                      log("url: $url");

                      await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      );
                    },
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            instruction.source,
                            style: const TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                              fontSize: 14,
                            ),
                          ),
                        ),

                        if (instruction.isOfficialSource)
                          const Icon(
                            Icons.verified,
                            color: Colors.blue,
                            size: 20,
                          ),

                        const Icon(
                          Icons.open_in_new,
                          color: Colors.blue,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
