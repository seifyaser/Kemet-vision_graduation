import 'package:flutter/material.dart';

class Retrybutton extends StatelessWidget {
  final VoidCallback? onRetry;
  const Retrybutton({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onRetry,
      icon: const Icon(Icons.refresh),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF5E4A04),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      label: const Text(
        "Retry",
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }
}


