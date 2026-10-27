// Play Store screenshots as goldens — the real timer with an in-memory
// session history and no sound, rendered offline:
//
//   flutter test --update-goldens store_screenshots/
//
// Writes 1080×2340 PNGs straight into graphix/apps/timer/screenshots/, where
// graphix/tools/make_slides_v2.py picks them up. The names keep their old
// .jpg ending (the decks reference them); the renderer reads the PNG data
// regardless. Outside test/ on purpose: the statistics follow today, so these
// are not regression tests.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mars_timer/main.dart';
import 'package:mars_timer/models/meditation_session.dart';
import 'package:mars_timer/providers/timer_provider.dart';
import 'package:mars_timer/screens/timer_screen.dart';
import 'package:mars_timer/services/audio_service.dart';
import 'package:mars_timer/services/database_service.dart';
import 'package:mars_timer/services/preferences_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../graphix/tools/store_phone.dart';

const _out = '../../graphix/apps/timer/screenshots';

/// Puts the timer where it was on the hand-made screenshots.
const _topInset = 103.0;

void main() {
  setUpAll(loadAppFonts);

  setUp(() {
    // WakelockPlus.enable/disable on start and stop.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
      (_) async => const StandardMessageCodec().encodeMessage([null]),
    );
  });

  /// The timer at 20 minutes with [prepTime] seconds of delay, without the
  /// debug buttons.
  Future<TimerProvider> launch(WidgetTester tester, {int prepTime = 0}) async {
    usePhone(tester, top: _topInset);
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues({'last_duration': 20, 'prep_time': prepTime});
    await tester.pumpWidget(withNavBar(
      MarsTimerApp(
        preferencesService: await PreferencesService.create(),
        databaseService: _MemoryDatabase(),
        audioService: _Silent(),
      ),
      dark: true,
    ));
    // The first frame still has the debug buttons, which overflow a phone.
    expect(tester.takeException(), isA<FlutterError>());
    final provider = Provider.of<TimerProvider>(tester.element(find.byType(TimerScreen)), listen: false)
      ..setDebugControlsVisible(false);
    await tester.pumpAndSettle();
    return provider;
  }

  Future<void> shoot(String name) => shootPhone('$_out/$name.jpg');

  testWidgets('01_home', (tester) async {
    await launch(tester);
    await shoot('01_home');
  });

  testWidgets('02_continue', (tester) async {
    final provider = await launch(tester);
    // Five and a half minutes past the bell; the counter shows it on its
    // first tick.
    provider.debugJumpToOvertime();
    await tester.pump(const Duration(milliseconds: 100));
    await shoot('02_continue');
    await provider.discardFinishedSession();
  });

  testWidgets('03_delay_home', (tester) async {
    await launch(tester, prepTime: 10);
    await shoot('03_delay_home');
  });

  testWidgets('03_delay_screen', (tester) async {
    final provider = await launch(tester, prepTime: 10);
    await tester.tapAt(const Offset(180, 150));
    await tester.pump();
    await shoot('03_delay_screen');
    await provider.stopTimer();
  });

  testWidgets('04_stats', (tester) async {
    final provider = await launch(tester);
    await tester.runAsync(provider.seedTestData);
    await tester.longPressAt(const Offset(180, 150));
    await tester.pumpAndSettle();
    await shoot('04_stats');
  });

  testWidgets('05_custom_preset_time', (tester) async {
    await launch(tester);
    await tester.longPress(find.text('5'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '30');
    await tester.pumpAndSettle();
    await shoot('05_custom_preset_time');
  });
}

/// The sessions table, in memory.
class _MemoryDatabase implements DatabaseService {
  final _sessions = <MeditationSession>[];

  @override
  Future<int> insertSession(MeditationSession session) async {
    _sessions.add(session);
    return _sessions.length;
  }

  @override
  Future<List<MeditationSession>> getAllSessions() async => [..._sessions]..sort((a, b) => b.date.compareTo(a.date));

  @override
  Future<int> getTotalMeditationTime() async => _sessions.fold<int>(0, (sum, s) => sum + s.duration);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// No singing bowl.
class _Silent implements AudioService {
  @override
  Future<void> initialize() async {}
  @override
  Future<void> playSound() async {}
  @override
  Future<void> stopSound() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
