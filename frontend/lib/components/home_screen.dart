import 'package:flutter/material.dart';

import 'advantagePage.dart';
import 'appBAr.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openAdvantages(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AdvantagePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBars(onSkip: () => _openAdvantages(context)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.landscape,
                  size: 120,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Explore Nature in Every Journey',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Plan your trips, explore new destinations, and create unforgettable memories.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 250),
              ElevatedButton.icon(
                onPressed: () => _openAdvantages(context),
                label: const Text('Get Started'),
                icon: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
