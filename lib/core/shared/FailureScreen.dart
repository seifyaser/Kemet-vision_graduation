import 'package:flutter/material.dart';
import 'package:kemetvision/core/helper/NoConnectionWidget.dart';
import 'package:kemetvision/core/helper/RetryButton.dart';

class FailureScreen extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const FailureScreen({super.key, required this.message,  this.onRetry});

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (message == "No Internet Connection" ||
    message.contains("Failed host lookup") ){
      
      content = NoConnectionWidget(onRetry: onRetry,);
    }

    else if (message.contains("timeout")) {
      content = _buildError("check your connection data", Colors.orange);
    }

    else if (message == "Your request was not found, please try later") {
      content = _buildError("Not Found (404)", Colors.deepPurple);
    }

    else if (message == "There is a problem with server, please try later") {
      content = _buildError("Server Error (500)", Colors.blue);
    }

    else if (message == "Request to ApiServer was canceld") {
      content = _buildError("Request Cancelled", Colors.black54);
    }

    else {
      content = _buildError(message, Colors.grey.shade800);
    }

    return Center(child: content);
  }

  Widget _buildError(String text, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.4)),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              color: color,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 16),
        Retrybutton(onRetry: onRetry  ,),
      ],
    );
  }

  
}
