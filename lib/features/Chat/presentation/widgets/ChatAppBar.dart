import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    const titleColor = Color(0xFF5F4B02);
    const iconColor = Color(0xFF64500D);

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded, color: iconColor, size: 20),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        'Kemet Assistant',
        style: GoogleFonts.elMessiri(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: titleColor,
          shadows: [
            Shadow(
              color: Colors.black.withOpacity(0.4),
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
