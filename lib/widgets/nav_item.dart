import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class NavItem extends StatelessWidget {

  final IconData icon;

  final String label;

  final bool isSelected;

  final VoidCallback onTap;

  const NavItem({

    super.key,

    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(

            icon,

            color:
            isSelected
                ? AppColors.primary
                : AppColors.outline,

            size: 26,
          ),

          const SizedBox(height: 6),

          Text(

            label,

            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(

              color:
              isSelected
                  ? AppColors.primary
                  : AppColors.outline,

              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}