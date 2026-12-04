import 'package:flutter_test/flutter_test.dart';
import 'package:obtainium/providers/settings_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The two source-level switches (Settings → Source-specific): the APKMirror
/// adapter and the app page's Play Store availability probe. Both default on,
/// so an existing install keeps behaving exactly as before until it opts out.
void main() {
  late SharedPreferences prefs;
  late SettingsProvider settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    prefs = await SharedPreferences.getInstance();
    settings = SettingsProvider()..prefs = prefs;
  });

  test('both source switches default to on', () {
    expect(settings.enableApkMirrorSource, isTrue);
    expect(settings.checkPlayStoreAvailability, isTrue);
  });

  test('turning the APKMirror source off persists and can be undone', () {
    settings.enableApkMirrorSource = false;
    expect(settings.enableApkMirrorSource, isFalse);
    expect(prefs.getBool('enableApkMirrorSource'), isFalse);

    settings.enableApkMirrorSource = true;
    expect(settings.enableApkMirrorSource, isTrue);
    expect(prefs.getBool('enableApkMirrorSource'), isTrue);
  });

  test('the Play Store availability probe is independent of it', () {
    settings.checkPlayStoreAvailability = false;
    expect(settings.checkPlayStoreAvailability, isFalse);
    expect(settings.enableApkMirrorSource, isTrue,
        reason: 'switching off Play Store must not switch off APKMirror');

    settings.checkPlayStoreAvailability = true;
    expect(settings.checkPlayStoreAvailability, isTrue);
  });
}
