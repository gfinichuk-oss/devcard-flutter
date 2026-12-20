import 'package:flutter/widgets.dart';

/// Один контакт: іконка та підпис.
class Contact {
  const Contact({required this.icon, required this.label});

  final IconData icon;
  final String label;
}
