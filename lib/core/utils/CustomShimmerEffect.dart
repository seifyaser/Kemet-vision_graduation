import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomSkeletonizer extends StatelessWidget {
  final bool enabled;
  final Widget child;

  const CustomSkeletonizer({
    super.key,
    required this.enabled,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: enabled,
      
      effect: ShimmerEffect(
        baseColor: Colors.grey.shade300,
        highlightColor: const Color(0xFF9B8C4F).withOpacity(0.3),
      ),
      child: child,
    );
  }
}
