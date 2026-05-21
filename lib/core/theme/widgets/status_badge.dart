import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class StatusBadge extends StatelessWidget {

  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  Color getStatusColor() {

    switch(status.toUpperCase()) {

      case "PUBLISHED":
        return AppColors.statusPublished;

      case "RENTED":
        return AppColors.statusRented;

      case "DRAFT":
        return AppColors.statusDraft;

      case "ARCHIVED":
        return AppColors.statusArchived;

      case "PENDING":
        return AppColors.statusPending;

      case "ACCEPTED":
        return AppColors.statusAccepted;

      case "REJECTED":
        return AppColors.statusRejected;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color: getStatusColor(),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(

        status,

        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}