import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isUser;
  final String? timestamp;
  final bool isTyping;
  final String? imagePath;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isUser,
    this.timestamp,
    this.isTyping = false,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: isUser
          ? _buildUserBubble(context)
          : _buildAiBubble(context),
    );
  }

  Widget _buildAiBubble(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // AI Avatar
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFF0EBE0),
            border: Border.all(
              color: const Color(0xFF9B8242),
              width: 1.5,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.auto_awesome,
              size: 18,
              color: Color(0xFF9B8242),
            ),
          ),
        ),

        const SizedBox(width: 10),

        // Bubble
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.72,
            ),
            child: Container(
              padding: EdgeInsets.all(imagePath != null ? 12 : 16),
              decoration: BoxDecoration(
                color: const Color(0xFFEDEAE3),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
                border: null,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE5E0D1).withOpacity(0.25),
                    blurRadius: 6,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: isTyping
                  ? const _TypingIndicator()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (imagePath != null) ...[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              File(imagePath!).absolute,
                              fit: BoxFit.cover,
                            ),
                          ),
                          if (message.isNotEmpty)
                            const SizedBox(height: 10),
                        ],
                        if (message.isNotEmpty)
                          Text(
                            message,
                            textAlign: TextAlign.start,
                            softWrap: true,
                            style: GoogleFonts.elMessiri(
                              fontSize: 14.5,
                              height: 1.5,
                              color: const Color(0xFF1A1A1A),
                            ),
                          ),
                      ],
                    ),
            ),
          ),
        ),

        const SizedBox(width: 40),
      ],
    );
  }

  Widget _buildUserBubble(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(width: 50),
            Flexible(
              child: Container(
                padding: EdgeInsets.all(imagePath != null ? 12 : 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF5f4b02),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (imagePath != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(imagePath!).absolute,
                          fit: BoxFit.cover,
                        ),
                      ),
                      if (message.isNotEmpty) const SizedBox(height: 8),
                    ],
                    if (message.isNotEmpty)
                      Text(
                        message,
                        style: GoogleFonts.inter(
                          fontSize: 14.5,
                          height: 1.55,
                          color: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        if (timestamp != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  timestamp!,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: Colors.black38,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.done_all,
                  size: 14,
                  color: const Color(0xFF64500D),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// ─── Animated three-dot typing indicator ─────────────────────────────────────

class _TypingIndicator extends StatefulWidget {
  const _TypingIndicator();

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      3,
      (i) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );
    _animations = _controllers
        .map(
          (c) => Tween<double>(begin: 0, end: -6).animate(
            CurvedAnimation(parent: c, curve: Curves.easeInOut),
          ),
        )
        .toList();

    for (int i = 0; i < 3; i++) {
      Future.delayed(Duration(milliseconds: i * 180), () {
        if (mounted) _controllers[i].repeat(reverse: true);
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dotColor = const Color(0xFF64500D);

    return SizedBox(
      height: 20,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) {
          return AnimatedBuilder(
            animation: _animations[i],
            builder: (_, __) => Transform.translate(
              offset: Offset(0, _animations[i].value),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: dotColor,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}