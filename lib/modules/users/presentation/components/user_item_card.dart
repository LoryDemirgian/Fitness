import 'package:flutter/material.dart';
import 'package:gymify/core/constants/app_colors.dart';

class UserItemCard extends StatelessWidget {
  final String image;
  final String description;

  const UserItemCard({
    super.key,
    required this.image,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.black, width: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              image,
              width: 125,
              height: 106,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              description,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }
}
