import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetStartedButton extends StatelessWidget {
  const GetStartedButton({super.key});

  Future<void> completeWelcome(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isFirstTime', false);
    await prefs.setBool('isFirstWelcome', false);

    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: () {
          completeWelcome(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE5E2D7),
          foregroundColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Get Started', style: TextStyle(fontSize: 16)),
            SizedBox(width: 8),
            Icon(Icons.double_arrow_rounded),
          ],
        ),
      ),
    );
  }
}
