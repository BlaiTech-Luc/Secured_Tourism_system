import 'package:flutter/material.dart';

import 'appBAr.dart';
import 'createAccount.dart';

class AdvantagePage extends StatelessWidget {
  const AdvantagePage({super.key});

  void _openAccount(BuildContext context, {bool login = false}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AccountCreationScreen(initialLogin: login),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBars(onSkip: () => _openAccount(context)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Don't miss the advantages!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Everything you need for seamless leisure navigation.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 24),
              const InfoMessage(
                icon: Icons.calendar_today,
                title: 'Planned Enjoyment',
                message:
                    'Personalize your journey responsibly to experience the best curated sights.',
              ),
              const SizedBox(height: 12),
              const InfoMessage(
                icon: Icons.gps_fixed,
                title: 'Live GPS & Tracking',
                message:
                    'Real-time distance meters, waypoint warnings, and offline trail maps.',
              ),
              const SizedBox(height: 12),
              const InfoMessage(
                icon: Icons.gpp_good,
                title: 'Safety & Fellow Network',
                message:
                    'Connect with companion tourists and broadcast emergency alerts quickly.',
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => _openAccount(context),
                child: const Text('Create Account'),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? '),
                  TextButton(
                    onPressed: () => _openAccount(context, login: true),
                    child: const Text('Log in'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoMessage extends StatelessWidget {
  const InfoMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(message),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
