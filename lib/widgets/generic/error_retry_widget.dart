import 'package:flutter/material.dart';

class ErrorRetryWidget extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;
  const ErrorRetryWidget({
    super.key,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Error: ${error.toString()}', textAlign: TextAlign.center),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
