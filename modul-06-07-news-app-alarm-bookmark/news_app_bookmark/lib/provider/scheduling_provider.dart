import 'dart:developer';

import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/material.dart';

import '/utils/background_service.dart';
import '/utils/date_time_helper.dart';

class SchedulingProvider extends ChangeNotifier {
  bool _isScheduled = false;
  bool get isScheduled => _isScheduled;

  // ✅ dipakai untuk sync dari SharedPreferences saat app start
  void setScheduled(bool value) {
    _isScheduled = value;
    notifyListeners();
  }

  Future<bool> scheduledNews(bool value) async {
    _isScheduled = value;
    notifyListeners();

    if (_isScheduled) {
      log('Scheduling News Activated');

      final result = await AndroidAlarmManager.periodic(
        const Duration(hours: 24),
        1,
        BackgroundService.callback,
        startAt: DateTimeHelper.format(),
        exact: true,
        wakeup: true,
      );

      // kalau gagal schedule, balikin state
      if (!result) {
        _isScheduled = false;
        notifyListeners();
      }

      return result;
    } else {
      log('Scheduling News Canceled');

      final result = await AndroidAlarmManager.cancel(1);

      // kalau cancel gagal, balikin state (jarang terjadi, tapi aman)
      if (!result) {
        _isScheduled = true;
        notifyListeners();
      }

      return result;
    }
  }
}
