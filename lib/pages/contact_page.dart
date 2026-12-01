import 'package:flutter/material.dart';

import '../widgets/page_heading.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  static const List<_ContactItem> _items = <_ContactItem>[
    _ContactItem(Icons.mail_outline, 'Email', 'hello@assignment1.dev'),
    _ContactItem(Icons.call_outlined, 'Phone', '+20 100 000 0000'),
    _ContactItem(Icons.location_on_outlined, 'Location', 'Cairo, Egypt'),
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const PageHeading(
              title: 'Contact',
              subtitle: 'Reach out through any of the channels below.',
              icon: Icons.support_agent_outlined,
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                children: <Widget>[
                  for (final _ContactItem item in _items)
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          item.icon,
                          size: 20,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                      title: Text(item.label),
                      subtitle: Text(item.value),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _backToHome(context),
              icon: const Icon(Icons.home_rounded),
              label: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  void _backToHome(BuildContext context) {
    Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
  }
}

class _ContactItem {
  const _ContactItem(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;
}
