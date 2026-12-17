import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:news_app_bookmark/data/preferences/preferences_helper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('PreferencesHelper can save and read dark theme', () async {
    SharedPreferences.setMockInitialValues({});

    final prefs = await SharedPreferences.getInstance();
    final helper = PreferencesHelper(sharedPreferences: Future.value(prefs));

    expect(await helper.isDarkTheme, false);

    helper.setDarkTheme(true);
    expect(await helper.isDarkTheme, true);
  });

  test('PreferencesHelper can save and read daily news', () async {
    SharedPreferences.setMockInitialValues({});

    final prefs = await SharedPreferences.getInstance();
    final helper = PreferencesHelper(sharedPreferences: Future.value(prefs));

    expect(await helper.isDailyNewsActive, false);

    helper.setDailyNews(true);
    expect(await helper.isDailyNewsActive, true);
  });
}
