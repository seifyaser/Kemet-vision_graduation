import 'package:flutter/material.dart';

class OnboardingNextButton extends StatelessWidget {
  final bool isLastPage;
  final PageController controller;
  final VoidCallback onFinish;

  const OnboardingNextButton({
    super.key,
    required this.isLastPage,
    required this.controller,
    required this.onFinish,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 60),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff7D6305),
          shape: const CircleBorder(),
          padding: const EdgeInsets.all(16),
        ),
        onPressed: () {
          if (isLastPage) {
            onFinish();
          } else {
            controller.nextPage(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
        },
        child: const Icon(
          Icons.arrow_forward,
          color: Colors.white,
          size: 25,
        ),
      ),
    );
  }
}
