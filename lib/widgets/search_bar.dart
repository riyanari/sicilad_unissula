import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class CustomSearchBar extends StatelessWidget {
  final bool isDarkMode;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const CustomSearchBar({
    super.key,
    required this.isDarkMode,
    this.hintText = 'Cari layanan...',
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final surfaceColor = isDarkMode ? AppColors.darkSurface : AppColors.lightSurface;
    final textColor = isDarkMode ? AppColors.darkText : AppColors.lightText;
    final hintColor = isDarkMode ? Colors.grey.shade500 : Colors.grey.shade600;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
          border: Border.all(
            color: isDarkMode ? Colors.transparent : Colors.grey.shade300,
            width: 0.5,
          ),
        ),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: hintColor),
            prefixIcon: Icon(Icons.search, color: AppColors.mutedGold),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15),
          ),
          style: TextStyle(color: textColor),
        ),
      ),
    );
  }
}