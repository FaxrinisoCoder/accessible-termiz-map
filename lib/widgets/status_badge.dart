import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color get backgroundColor {
    switch (status) {
      case 'Mos':
        return Colors.green.shade100;
      case 'Qisman mos':
        return Colors.orange.shade100;
      default:
        return Colors.red.shade100;
    }
  }

  Color get textColor {
    switch (status) {
      case 'Mos':
        return Colors.green.shade800;
      case 'Qisman mos':
        return Colors.orange.shade800;
      default:
        return Colors.red.shade800;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}