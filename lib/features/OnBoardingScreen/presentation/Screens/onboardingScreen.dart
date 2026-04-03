import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kemetvision/features/OnBoardingScreen/data/models/onBoardingData.daRT';
import 'package:kemetvision/features/OnBoardingScreen/presentation/widgets/OnBoardingNextButton.dart';
import 'package:kemetvision/features/OnBoardingScreen/presentation/widgets/OnBoardingPageView.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isFirstTime', false);
    await prefs.setBool('isFirstWelcome', true);

    if (mounted) {
      context.go('/started');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF7F6F2),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  Expanded(
                    child: OnboardingPageView(
                      controller: _controller,
                      data: onboardingData,
                      onPageChanged: (index) {
                        setState(() {
                          isLastPage = index == onboardingData.length - 1;
                        });
                      },
                    ),
                  ),

                  OnboardingNextButton(
                    isLastPage: isLastPage,
                    controller: _controller,
                    onFinish: finishOnboarding,
                  ),

                  SizedBox(height: screenHeight * 0.04),
                ],
              ),
            ),

            if (!isLastPage)
              Positioned(
                top: screenHeight * 0.012,
                right: screenWidth * 0.03,
                child: TextButton(
                  onPressed: () async {
                    await finishOnboarding();
                  },
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
