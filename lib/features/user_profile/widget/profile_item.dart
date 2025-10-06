
import 'package:flutter/material.dart';
class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.label,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.black87),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black,
              ),
            ),
          ),
          trailing ?? const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}