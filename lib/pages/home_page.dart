import 'package:flutter/material.dart';

import '../widgets/info_card.dart';
import '../widgets/page_heading.dart';
import 'about_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.asset(
                  'assets/images/home_banner.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 22),
            const PageHeading(
              title: 'Home',
              subtitle: 'This is the Home page of the Assignment 1 app.',
              icon: Icons.space_dashboard_outlined,
            ),
            const SizedBox(height: 20),
            const InfoCard(
              icon: Icons.auto_awesome_outlined,
              title: 'Clean interface',
              description:
                  'Material 3 widgets arranged with Scaffold, AppBar and layout widgets.',
            ),
            const SizedBox(height: 12),
            const InfoCard(
              icon: Icons.alt_route_outlined,
              title: 'Simple navigation',
              description:
                  'Move forward with buttons, or jump between pages with the bar below.',
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _openAbout(context),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Go to About'),
            ),
          ],
        ),
      ),
    );
  }

  void _openAbout(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const AboutPage(),
      ),
    );
  }
}
