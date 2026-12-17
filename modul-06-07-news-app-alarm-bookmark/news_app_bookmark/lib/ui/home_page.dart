import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/common/styles.dart';
import '/provider/preferences_provider.dart';
import '/provider/scheduling_provider.dart';
import '/ui/article_detail_page.dart';
import '/ui/article_list_page.dart';
import '/ui/bookmarks_page.dart';
import '/ui/settings_page.dart';
import '/utils/notification_helper.dart';
import '/widgets/platform_widget.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/home_page';

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _bottomNavIndex = 0;
  static const String _headlineText = 'Headline';

  final NotificationHelper _notificationHelper = NotificationHelper();

  final List<Widget> _listWidget = const [
    ArticleListPage(),
    BookmarksPage(),
    SettingsPage(),
  ];

  final List<BottomNavigationBarItem> _bottomNavBarItems = [
    BottomNavigationBarItem(
      icon: Icon(Platform.isIOS ? CupertinoIcons.news : Icons.public),
      label: _headlineText,
    ),
    BottomNavigationBarItem(
      icon: Icon(
        Platform.isIOS ? CupertinoIcons.bookmark : Icons.collections_bookmark,
      ),
      label: BookmarksPage.bookmarksTitle,
    ),
    BottomNavigationBarItem(
      icon: Icon(Platform.isIOS ? CupertinoIcons.settings : Icons.settings),
      label: SettingsPage.settingsTitle,
    ),
  ];

  void _onBottomNavTapped(int index) {
    setState(() => _bottomNavIndex = index);
  }

  Widget _buildAndroid(BuildContext context) {
    return Scaffold(
      body: _listWidget[_bottomNavIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: secondaryColor,
        currentIndex: _bottomNavIndex,
        items: _bottomNavBarItems,
        onTap: _onBottomNavTapped,
      ),
    );
  }

  Widget _buildIos(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: _bottomNavBarItems,
        activeColor: secondaryColor,
      ),
      tabBuilder: (context, index) => _listWidget[index],
    );
  }

  @override
  void initState() {
    super.initState();

    // Klik notifikasi -> buka detail
    _notificationHelper.configureSelectNotificationSubject(
      ArticleDetailPage.routeName,
    );

    // SYNC: ambil status scheduling dari SharedPreferences lalu set ke SchedulingProvider
    Future.microtask(() async {
      final prefProvider =
          Provider.of<PreferencesProvider>(context, listen: false);
      final schedProvider =
          Provider.of<SchedulingProvider>(context, listen: false);

      // Ambil nilai yang tersimpan (async)
      final isActive =
          await prefProvider.preferencesHelper.isDailyNewsActive;

      // ✅ penting: jangan pakai context kalau widget sudah dispose
      if (!mounted) return;

      // Set switch scheduling sesuai state tersimpan
      schedProvider.setScheduled(isActive);
    });
  }

  @override
  void dispose() {
    // kalau kamu pakai global subject seperti ini, tutup saat app ditutup
    selectNotificationSubject.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PlatformWidget(androidBuilder: _buildAndroid, iosBuilder: _buildIos);
  }
}
