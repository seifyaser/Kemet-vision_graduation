import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NewSessionBadge extends StatelessWidget {
  const NewSessionBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFF5EED8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF9B8242).withOpacity(0.5),
              width: 1,
            ),
          ),
          child: Text(
            'NEW SESSION',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
              color: const Color(0xFF64500D),
            ),
          ),
        ),
      ),
    );
  }
}
