import 'package:flutter/material.dart';
import '../../models/menu_item.dart';
import '../../theme/colors.dart';

class MenuGrid extends StatelessWidget {
  final List<MenuItem> menuItems;
  final Function(String) onItemTap;
  final bool isDarkMode;

  const MenuGrid({
    super.key,
    required this.menuItems,
    required this.onItemTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.0,
          mainAxisSpacing: 12.0,
          childAspectRatio: 1.1,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return _buildMenuGridItem(item, index);
        },
      ),
    );
  }

  Widget _buildMenuGridItem(MenuItem item, int index) {
    final bool isSpecial = (item.title == 'Chat Admin');
    final cardColor = isDarkMode ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDarkMode ? AppColors.darkText : AppColors.lightText;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onItemTap(item.title),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(15),
            border: isSpecial
                ? Border.all(color: item.color, width: 2)
                : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.1),
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, color: item.color, size: 24),
              ),
              Text(
                item.title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: isSpecial ? FontWeight.w700 : FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}