import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onThemeChanged;
  final bool isDarkMode;
  final String? title;
  final String? subtitle;

  const CustomAppBar({
    super.key,
    required this.onThemeChanged,
    required this.isDarkMode,
    this.title = 'Dashboard Layanan',
    this.subtitle = 'Selamat Datang, Budi',
  });

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 20);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.deepGreen,
              AppColors.deepGreen.withOpacity(0.9)
            ],
          ),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title!,
            style: TextStyle(
              color: AppColors.mutedGold,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: 2),
            Text(
              subtitle!,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
      actions: [
        // Icon Notifikasi
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.mutedGold.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.notifications_none, color: AppColors.mutedGold, size: 22),
          ),
          onPressed: () {},
        ),

        // Icon Toggle Theme (Matahari/Bulan)
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.mutedGold.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: animation,
                  child: child,
                );
              },
              child: isDarkMode
                  ? Icon(
                Icons.light_mode,
                key: ValueKey('light'),
                color: AppColors.mutedGold,
                size: 22,
              )
                  : Icon(
                Icons.dark_mode,
                key: ValueKey('dark'),
                color: AppColors.mutedGold,
                size: 22,
              ),
            ),
          ),
          onPressed: onThemeChanged,
        ),

        SizedBox(width: 8),
      ],
    );
  }
}