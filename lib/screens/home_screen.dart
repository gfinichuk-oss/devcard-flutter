import 'package:material_ui/material_ui.dart';

import '../models/contact.dart';
import '../widgets/contact_card.dart';

/// Єдиний екран застосунку: аватар, ім'я, спеціальність, контакти.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;

  static const String _name = 'Григорій Фінічук';
  static const String _specialty = 'Мобільний розробник (Flutter)';

  // Замініть на свої справжні дані.
  static const List<Contact> _contacts = [
    Contact(icon: Icons.email_outlined, label: 'name@example.com'),
    Contact(icon: Icons.phone_outlined, label: '+380 00 000 00 00'),
    Contact(icon: Icons.telegram, label: '@your_telegram'),
    Contact(icon: Icons.code, label: 'github.com/your-name'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Візитівка')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: CircleAvatar(
                radius: 56,
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                child: Text('ГФ', style: theme.textTheme.headlineLarge),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _name,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              _specialty,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colors.secondary,
              ),
            ),
            const SizedBox(height: 24),
            for (final contact in _contacts) ContactCard(contact: contact),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onToggleTheme,
              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              label: const Text('Змінити тему'),
            ),
          ],
        ),
      ),
    );
  }
}
