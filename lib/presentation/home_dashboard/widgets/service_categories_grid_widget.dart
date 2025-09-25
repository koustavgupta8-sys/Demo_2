import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import './service_category_card_widget.dart';

class ServiceCategoriesGridWidget extends StatelessWidget {
  final List<Map<String, dynamic>> categories;

  const ServiceCategoriesGridWidget({
    super.key,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Our Services',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.brightness == Brightness.dark
                  ? AppTheme.pureWhite
                  : AppTheme.primaryBlack,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 4.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 0.85,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return ServiceCategoryCardWidget(
                category: categories[index],
                onTap: () {
                  Navigator.pushNamed(context, '/service-category-listing');
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
