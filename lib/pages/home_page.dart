import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/banner_item.dart';
import '../models/menu_item.dart';
import '../theme/colors.dart';
import '../widgets/banner_carousel.dart';
import 'bottom_navigation_bar.dart';
import 'floating_action_button.dart';
import 'home/informasi_penting_card.dart';
import 'home/menu_grid.dart';
import 'home/quick_stats.dart';
import 'home/section_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  bool _isDarkMode = true;

  final List<MenuItem> menuItems = const [
    MenuItem(title: 'Program IEPT', icon: Icons.school, color: AppColors.primaryColor),
    MenuItem(title: 'Layanan Cetak', icon: Icons.print, color: Color(0xFF03A9F4)),
    MenuItem(title: 'Pemesanan Modul', icon: Icons.book_online, color: AppColors.mutedGold),
    MenuItem(title: 'Umum', icon: Icons.info_outline, color: Color(0xFF9E9E9E)),
    MenuItem(title: 'Chat Admin', icon: Icons.chat_bubble_outline, color: Color(0xFFE91E63)),
    MenuItem(title: 'Setting Profile', icon: Icons.settings, color: Color(0xFF795548)),
  ];

  final List<BannerItem> banners = const [
    BannerItem(
      title: 'Program IEPT 2025',
      subtitle: 'Daftar sebelum 15 November 2025',
      color: AppColors.primaryColor,
      icon: Icons.school,
    ),
    BannerItem(
      title: 'Layanan Cetak',
      subtitle: 'Cetak dokumen dengan kualitas terbaik',
      color: Color(0xFF03A9F4),
      icon: Icons.print,
    ),
    BannerItem(
      title: 'Modul Baru',
      subtitle: 'Tersedia modul pembelajaran terbaru',
      color: AppColors.mutedGold,
      icon: Icons.book,
    ),
  ];

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic status bar color based on theme
    SystemChrome.setSystemUIOverlayStyle(
      _isDarkMode
          ? SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      )
          : SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Theme(
      data: _isDarkMode
          ? ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.darkBackground,
        cardColor: AppColors.darkCard,
      )
          : ThemeData.light().copyWith(
        scaffoldBackgroundColor: AppColors.lightBackground,
        cardColor: AppColors.lightCard,
      ),
      child: Scaffold(
        backgroundColor: _isDarkMode ? AppColors.darkBackground : AppColors.lightBackground,
        body: SafeArea(
          child: _buildBodyContent(),
        ),
        bottomNavigationBar: CustomBottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          isDarkMode: _isDarkMode,
        ),
        floatingActionButton: CustomFloatingActionButton(
          onPressed: () {},
          isDarkMode: _isDarkMode,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }

  Widget _buildHeader() {
    final textColor = _isDarkMode ? AppColors.darkText : AppColors.lightText;
    final secondaryTextColor = _isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, Budi! 👋',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Apa yang ingin Anda lakukan hari ini?',
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          Row(
            children: [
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
                    child: _isDarkMode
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
                onPressed: _toggleTheme,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBodyContent() {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeader(),

          BannerCarousel(banners: banners),
          const SizedBox(height: 30),

          QuickStats(isDarkMode: _isDarkMode),
          const SizedBox(height: 30),

          SectionHeader(
            title: 'Akses Layanan Cepat',
            showSeeAll: true,
            isDarkMode: _isDarkMode,
          ),
          const SizedBox(height: 20),

          MenuGrid(
            menuItems: menuItems,
            onItemTap: (title) => print('Navigasi ke $title'),
            isDarkMode: _isDarkMode,
          ),

          const SizedBox(height: 40),

          InformasiPentingCard(isDarkMode: _isDarkMode),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}