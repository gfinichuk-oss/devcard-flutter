import 'package:material_ui/material_ui.dart';

import '../models/contact.dart';

/// Картка контакту. Використовується для кожного рядка списку.
class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(contact.icon, color: colors.primary),
        title: Text(contact.label),
      ),
    );
  }
}
