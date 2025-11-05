import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class InformasiPentingCard extends StatelessWidget {
  final bool isDarkMode;

  const InformasiPentingCard({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDarkMode ? AppColors.darkText : AppColors.lightText;
    final secondaryTextColor = isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDarkMode
                ? [
              AppColors.primaryColor.withOpacity(0.15),
              AppColors.mutedGold.withOpacity(0.05),
            ]
                : [
              AppColors.primaryColor.withOpacity(0.08),
              AppColors.mutedGold.withOpacity(0.03),
            ],
          ),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: AppColors.primaryColor.withOpacity(isDarkMode ? 0.3 : 0.2),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.mutedGold.withOpacity(isDarkMode ? 0.2 : 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                  Icons.campaign,
                  color: AppColors.mutedGold,
                  size: 24
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pengumuman Penting',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Batas waktu pendaftaran Program IEPT akan berakhir pada 15 November 2025. Segera daftar!',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(isDarkMode ? 0.3 : 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Sisa 30 hari',
                      style: TextStyle(
                        color: AppColors.mutedGold,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}