import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isDarkMode;

  const CustomFloatingActionButton({
    super.key,
    required this.onPressed,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 0),
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: AppColors.mutedGold,
        foregroundColor: isDarkMode ? AppColors.darkBackground : Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.chat_bubble_outline, size: 24),
      ),
    );
  }
}