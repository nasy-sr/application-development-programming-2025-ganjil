import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/provider/preferences_provider.dart';
import '/provider/scheduling_provider.dart';
import '/widgets/custom_dialog.dart';
import '/widgets/platform_widget.dart';

class SettingsPage extends StatelessWidget {
  static const String settingsTitle = 'Settings';

  const SettingsPage({super.key});

  Widget _buildAndroid(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(settingsTitle)),
      body: _buildList(context),
    );
  }

  Widget _buildIos(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(settingsTitle)),
      child: _buildList(context),
    );
  }

  Widget _buildList(BuildContext context) {
    return ListView(
      children: [
        Consumer<PreferencesProvider>(
          builder: (context, provider, child) {
            return Material(
              child: ListTile(
                title: const Text('Dark Theme'),
                trailing: Switch.adaptive(
                  value: provider.isDarkTheme,
                  onChanged: (value) => provider.enableDarkTheme(value),
                ),
              ),
            );
          },
        ),

        // Scheduling News (FIX)
        Consumer2<SchedulingProvider, PreferencesProvider>(
          builder: (context, scheduled, pref, _) {
            return Material(
              child: ListTile(
                title: const Text('Scheduling News'),
                trailing: Switch.adaptive(
                  value: scheduled.isScheduled, // FIX: pakai isScheduled
                  onChanged: (value) async {
                    if (Platform.isIOS) {
                      customDialog(context);
                      return;
                    }

                    final success = await scheduled.scheduledNews(value);

                    // simpan preferences hanya kalau schedule sukses
                    if (success) {
                      pref.enableDailyNews(value);
                    } else {
                      // kalau gagal, balikin state ke false
                      scheduled.setScheduled(false);
                      pref.enableDailyNews(false);
                    }
                  },
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PlatformWidget(androidBuilder: _buildAndroid, iosBuilder: _buildIos);
  }
}
