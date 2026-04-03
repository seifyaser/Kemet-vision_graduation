import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Nosearchfound extends StatelessWidget {
  const Nosearchfound({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          child: Center(
              child: SvgPicture.asset(
                'assets/SearchEmpty.svg',
                // width: 200,
                // height: 200,
              ),
            ),
        ),
        const SizedBox(height: 16),
        
      ],
    );
  }
}