import 'package:flutter/material.dart';

import '../widgets/info_card.dart';
import '../widgets/page_heading.dart';
import 'contact_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const PageHeading(
              title: 'About',
              subtitle: 'A small Flutter project built for Assignment 1.',
              icon: Icons.groups_2_outlined,
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  'This app demonstrates multi-page navigation in Flutter. '
                  'Every page is a separate widget with its own Scaffold and '
                  'AppBar, and the pages are connected with simple, explicit '
                  'navigation buttons.',
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const InfoCard(
              icon: Icons.widgets_outlined,
              title: 'Built with',
              description: 'Flutter and Dart, using Material 3 components only.',
            ),
            const SizedBox(height: 12),
            const InfoCard(
              icon: Icons.layers_outlined,
              title: 'Project structure',
              description:
                  'Pages, shared widgets and the app theme each live in their own folder.',
            ),
            const SizedBox(height: 12),
            const InfoCard(
              icon: Icons.school_outlined,
              title: 'Purpose',
              description:
                  'Practice Scaffold, AppBar, layout widgets and navigation.',
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _openContact(context),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Go to Contact'),
            ),
          ],
        ),
      ),
    );
  }

  void _openContact(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const ContactPage(),
      ),
    );
  }
}
