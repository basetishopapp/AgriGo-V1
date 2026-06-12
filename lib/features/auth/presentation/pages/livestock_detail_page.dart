import 'package:flutter/material.dart';

class LivestockDetailPage extends StatelessWidget {
  final String livestockId;

  const LivestockDetailPage({
    super.key,
    required this.livestockId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Livestock Details'),
      ),
      body: Center(
        child: Text(
          'Livestock ID: $livestockId',
        ),
      ),
    );
  }
}