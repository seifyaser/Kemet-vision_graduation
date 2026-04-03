import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class ChatInputBar extends StatefulWidget {
  final void Function(String message, XFile? image)? onSend;

  const ChatInputBar({super.key, this.onSend});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final TextEditingController _controller = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  XFile? _attachedImage;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateHasText);
  }

  void _updateHasText() {
    final hasText = _controller.text.trim().isNotEmpty || _attachedImage != null;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty && _attachedImage == null) return;

    widget.onSend?.call(text, _attachedImage);

    _controller.clear();

    setState(() {
      _attachedImage = null;
    });

    _updateHasText();
  }

  void _showMediaPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _MediaPickerSheet(
        onCamera: () async {
          Navigator.of(ctx).pop();
          final file = await _picker.pickImage(source: ImageSource.camera);

          if (file != null) {
            setState(() {
              _attachedImage = file;
            });

            _updateHasText();
          }
        },
        onGallery: () async {
          Navigator.of(ctx).pop();
          final file = await _picker.pickImage(source: ImageSource.gallery);

          if (file != null) {
            setState(() {
              _attachedImage = file;
            });

            _updateHasText();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const barBg = Color(0xFFFFFFFF);
    const fieldBg = Color(0xFFEDEAE3);
    const hintColor = Color(0xFF9E9283);
    const sendBg = Color(0xFF64500D);
    const iconColor = Color(0xFF141B34);

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: const BoxDecoration(
          color: Colors.transparent,
        ),
        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            /// IMAGE PREVIEW
            if (_attachedImage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12, left: 56),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: FileImage(File(_attachedImage!.path)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: -6,
                      right: -6,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _attachedImage = null;
                          });

                          _updateHasText();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFF1A1A1A),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              children: [

                /// MEDIA BUTTON (SEPARATE CIRCLE)
                GestureDetector(
                  onTap: _showMediaPicker,
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: fieldBg,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/addMedia.svg',
                        width: 20,
                        colorFilter:
                            const ColorFilter.mode(iconColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                /// TEXT FIELD
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: fieldBg,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.unspecified,
                      minLines: 1,
                      maxLines: 5,
                      onSubmitted: (_) => _handleSend(),
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF292929),
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ask Kemet AI assistant',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 13.5,
                          color: hintColor,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                /// SEND BUTTON
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _hasText ? sendBg : sendBg.withOpacity(.55),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: _hasText ? _handleSend : null,
                      child: const Center(
                        child: Icon(
                          Icons.arrow_upward_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// MEDIA PICKER SHEET

class _MediaPickerSheet extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  const _MediaPickerSheet({
    required this.onCamera,
    required this.onGallery,
  });

  @override
  Widget build(BuildContext context) {
    const sheetBg = Color(0xFFFFFEF9);
    const dividerColor = Color(0xFFE0D8C8);
    const titleColor = Color(0xFF1A1A1A);
    const subtitleColor = Color(0xFF64500D);
    const iconBg = Color(0xFFF5EED8);

    return Container(
      decoration: const BoxDecoration(
        color: sheetBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'Add Media',
            style: GoogleFonts.elMessiri(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),

          const SizedBox(height: 20),

          const Divider(color: dividerColor),

          const SizedBox(height: 16),

          _PickerOption(
            icon: Icons.camera_alt_rounded,
            label: 'Take a Photo',
            subtitle: 'Open camera',
            iconBg: iconBg,
            iconColor: subtitleColor,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
            onTap: onCamera,
          ),

          const SizedBox(height: 12),

          _PickerOption(
            icon: Icons.photo_library_rounded,
            label: 'Choose from Gallery',
            subtitle: 'Browse your device photos',
            iconBg: iconBg,
            iconColor: subtitleColor,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
            onTap: onGallery,
          ),
        ],
      ),
    );
  }
}

class _PickerOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color iconBg;
  final Color iconColor;
  final Color titleColor;
  final Color subtitleColor;
  final VoidCallback onTap;

  const _PickerOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.iconBg,
    required this.iconColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 26),
            ),

            const SizedBox(width: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    color: subtitleColor,
                  ),
                ),
              ],
            ),

            const Spacer(),

            Icon(Icons.chevron_right_rounded, color: subtitleColor),
          ],
        ),
      ),
    );
  }
}