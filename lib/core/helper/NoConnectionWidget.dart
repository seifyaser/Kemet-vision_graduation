import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kemetvision/core/helper/RetryButton.dart';

class NoConnectionWidget extends StatelessWidget {
  final VoidCallback? onRetry;
  NoConnectionWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return  Column(
         mainAxisSize: MainAxisSize.min, 
      children: [
        Container(
          
          child: Center(
              child: SvgPicture.asset(
                'assets/NoConnection.svg',
                // width: 200,
                // height: 200,
              ),
            ),
        ),
        const SizedBox(height: 16),
        Retrybutton(onRetry: onRetry)
      ],
    );
    
  }
}