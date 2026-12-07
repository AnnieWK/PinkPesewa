import 'package:flutter/material.dart';

/// Confirmation screen for a money transfer (from the class4 exercise).
class SendMoneyScreen extends StatelessWidget {
  final String recipient;
  const SendMoneyScreen({super.key, required this.recipient});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black54,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Send Money')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Text('Pay $recipient', style: style),
            const SizedBox(height: 12),
            const Text('Amount GH\u20B550.00', style: style),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final messenger = ScaffoldMessenger.of(context);
                Navigator.pop(context);
                messenger.showSnackBar(
                  SnackBar(content: Text('Sent GH\u20B550.00 to $recipient')),
                );
              },
              child: const Text('Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}
