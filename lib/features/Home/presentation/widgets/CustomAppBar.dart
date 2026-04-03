import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Customappbar extends StatelessWidget implements PreferredSizeWidget {
  const Customappbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xfffffef9),
      elevation: 0,
      title: Row(
        children: [
          Image.asset(
            "assets/logoStart.png",
            height: 30,
          ),
          const SizedBox(width: 8),
          const Text(
            "Explore Egypt’s",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          SvgPicture.asset(
            "assets/Egypt.svg",
            height: 25,
          )
        ],
      ),
    );
  }


  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
