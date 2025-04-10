import 'package:gymify/core/core_component/app_network_image.dart';
import 'package:gymify/core/extensions/ui_extensions/category_component_theme.dart';
import 'package:gymify/modules/home/domain/entities/category_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryComponent extends StatelessWidget {
  const CategoryComponent({super.key, required this.category});

  final CategoryEntity category;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 40.w,
      decoration: Theme.of(context).categoryDecoration,
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: AppNetworkImage(
              url: category.photoUrl,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Category Name",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                category.name,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ))
        ],
      ),
    );
  }
}
