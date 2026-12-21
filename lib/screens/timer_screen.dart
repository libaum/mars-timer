import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mars_timer/l10n/l10n.dart';
import 'package:provider/provider.dart';
import '../providers/timer_provider.dart';
import '../theme/app_theme.dart';
import 'statistics_screen.dart';
import 'debug_settings_screen.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  bool _showStats = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<TimerProvider>(
      builder: (context, provider, child) {
        if (_showStats) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop) {
                setState(() => _showStats = false);
              }
            },
            child: GestureDetector(
              onTap: () => setState(() => _showStats = false),
              onLongPress: () => setState(() => _showStats = false),
              child: const StatisticsScreen(),
            ),
          );
        }

        return TimerScreenContent(
          provider: provider,
          onShowStats: () => setState(() => _showStats = true),
        );
      },
    );
  }
}

class TimerScreenContent extends StatelessWidget {
  final TimerProvider provider;
  final VoidCallback onShowStats;

  const TimerScreenContent({
    super.key,
    required this.provider,
    required this.onShowStats,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final statusBarHeight = mediaQuery.padding.top;

    return Scaffold(
      backgroundColor: AppTheme.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (provider.isIdle) {
            provider.startTimer();
          } else if (provider.isRunning) {
            provider.pauseTimer();
          } else if (provider.isPaused) {
            provider.resumeTimer();
          }
          // finished state: no tap action — use the overtime counter or buttons below
        },
        onLongPress: () {
          if (provider.isIdle) {
            onShowStats();
          }
        },
        onVerticalDragEnd: kDebugMode
            ? (details) {
                final velocity = details.primaryVelocity ?? 0;
                if (provider.isIdle && velocity < -300) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const DebugSettingsScreen(),
                    ),
                  );
                }
              }
            : null,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Ensure clicks are captured
                Container(color: Colors.transparent),

                // Timer Display with +/- controls
                Positioned(
                  left: 0,
                  right: 0,
                  top: screenHeight * 0.35 - statusBarHeight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Minus button
                      GestureDetector(
                        onTap: provider.isIdle
                            ? provider.decrementMeditationTime
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            '-',
                            style: AppTheme.outfitThin.copyWith(
                              fontSize: 50,
                              color: AppTheme.white.withValues(
                                alpha: provider.timerState == TimerState.idle
                                    ? 0.5
                                    : 0,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Timer
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          provider.isFinished
                              ? _formatDuration(
                                  provider.totalMeditationMs +
                                      (provider.overtimeAccepted
                                          ? provider.overtimeMs
                                          : 0),
                                )
                              : _formatTime(provider.remainingTime),
                          style: provider.isWarmup
                              ? AppTheme.outfitThin.copyWith(
                                  fontSize: 72,
                                  color: AppTheme.gray,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                )
                              : provider.isPaused
                              ? AppTheme.outfitThin.copyWith(
                                  fontSize: 72,
                                  color: AppTheme.gray,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                )
                              : AppTheme.outfitThin.copyWith(
                                  fontSize: 72,
                                  color: AppTheme.white,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                        ),
                      ),

                      // Plus button
                      GestureDetector(
                        onTap: provider.isIdle
                            ? provider.incrementMeditationTime
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            '+',
                            style: AppTheme.outfitThin.copyWith(
                              fontSize: 50,
                              color: AppTheme.white.withValues(
                                alpha: provider.timerState == TimerState.idle
                                    ? 0.5
                                    : 0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Quick Select Buttons (only in Idle)
                if (provider.timerState == TimerState.idle)
                  Positioned(
                    left: 0,
                    right: 0,
                    top: screenHeight * 0.52 - statusBarHeight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (kDebugMode && provider.debugControlsVisible)
                          GestureDetector(
                            onTap: provider.setTestDuration,
                            child: Container(
                              width: 56,
                              height: 56,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: AppTheme.darkGray,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '5s',
                                style: AppTheme.outfitLight.copyWith(
                                  fontSize: 16,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                  color: AppTheme.white,
                                ),
                              ),
                            ),
                          ),
                        if (kDebugMode && provider.debugControlsVisible)
                          GestureDetector(
                            onTap: provider.debugJumpToOvertime,
                            child: Container(
                              width: 56,
                              height: 56,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: AppTheme.darkGray,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                context.l10n.overtimeShort,
                                style: AppTheme.outfitLight.copyWith(
                                  fontSize: 16,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                  color: AppTheme.white,
                                ),
                              ),
                            ),
                          ),
                        ...provider.quickSelectSlots.asMap().entries.map((
                          entry,
                        ) {
                          final index = entry.key;
                          final time = entry.value;
                          final isSelected = provider.meditationTime == time;
                          return GestureDetector(
                            onTap: () => provider.setMeditationTime(time),
                            onLongPress: () =>
                                _editSlot(context, provider, index),
                            child: Container(
                              width: 56,
                              height: 56,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: AppTheme.black,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '$time',
                                style: AppTheme.outfitLight.copyWith(
                                  fontSize: 16,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                  color: isSelected
                                      ? AppTheme.white
                                      : AppTheme.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                // Prep Time Controls (only in Idle)
                if (provider.timerState == TimerState.idle)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 72,
                    child: Column(
                      children: [
                        if (provider.prepTime > 0) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: provider.decrementPrepTime,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 24,
                                  ),
                                  child: Text(
                                    '−',
                                    style: AppTheme.outfitThickerThin.copyWith(
                                      fontSize: 22,
                                      color: AppTheme.gray,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 160,

                                /// Translations of "10s delay" vary in length:
                                /// shrink to the box rather than wrap.
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    context.l10n.prepDelay(provider.prepTime),
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    style: AppTheme.outfitThickerThin.copyWith(
                                      fontSize: 22,
                                      color: AppTheme.white.withValues(
                                        alpha: 0.6,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: provider.incrementPrepTime,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 24,
                                  ),
                                  child: Text(
                                    '+',
                                    style: AppTheme.outfitThickerThin.copyWith(
                                      fontSize: 22,
                                      color: AppTheme.gray,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ] else ...[
                          GestureDetector(
                            onTap: provider.incrementPrepTime,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                context.l10n.addPrepDelay,
                                style: AppTheme.outfitThickerThin.copyWith(
                                  fontSize: 22,
                                  color: AppTheme.gray.withValues(alpha: 0.6),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                // Finished State — Overtime Counter
                if (provider.isFinished && !provider.overtimeAccepted)
                  Positioned(
                    left: 0,
                    right: 0,
                    top: screenHeight * 0.52 - statusBarHeight,
                    child: GestureDetector(
                      onTap: provider.overtimeAccepted
                          ? null
                          : provider.acceptOvertime,
                      child: Center(
                        child: Text(
                          _formatOvertime(provider.overtimeMs),
                          style: AppTheme.outfitThin.copyWith(
                            fontSize: 36,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: provider.overtimeAccepted
                                ? AppTheme.gray
                                : AppTheme.white.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ),
                  ),

                // Finished State — Discard / Save
                if (provider.isFinished)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 100,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: provider.discardFinishedSession,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 24,
                            ),
                            child: Text(
                              context.l10n.discard,
                              style: AppTheme.outfitThin.copyWith(
                                fontSize: 24,
                                letterSpacing: 2,
                                color: AppTheme.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 24),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: provider.saveFinishedSession,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 24,
                            ),
                            child: Text(
                              context.l10n.save,
                              style: AppTheme.outfitThin.copyWith(
                                fontSize: 24,
                                letterSpacing: 2,
                                color: AppTheme.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Pause Controls (Save/Clear)
                if (provider.isPaused)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 100,
                    child: Builder(
                      builder: (context) {
                        final elapsedMeditationTime =
                            !provider.wasPausedDuringPrep
                            ? provider.totalMeditationMs -
                                  provider.remainingTime
                            : 0;
                        final canSave =
                            !provider.wasPausedDuringPrep &&
                            elapsedMeditationTime > 0;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: provider.stopTimer,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 24,
                                ),
                                child: Text(
                                  context.l10n.clear,
                                  style: AppTheme.outfitThin.copyWith(
                                    fontSize: 24,
                                    letterSpacing: 2,
                                    color: AppTheme.white,
                                  ),
                                ),
                              ),
                            ),
                            if (canSave) ...[
                              const SizedBox(width: 24),
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: provider.savePartialSession,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 24,
                                  ),
                                  child: Text(
                                    context.l10n.save,
                                    style: AppTheme.outfitThin.copyWith(
                                      fontSize: 24,
                                      letterSpacing: 2,
                                      color: AppTheme.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _editSlot(BuildContext context, TimerProvider provider, int index) {
    final controller = TextEditingController(
      text: '${provider.quickSelectSlots[index]}',
    );
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: AppTheme.darkGray,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            textAlign: TextAlign.center,
            style: AppTheme.outfitThin.copyWith(
              fontSize: 48,
              color: AppTheme.white,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: '—',
              hintStyle: AppTheme.outfitThin.copyWith(
                fontSize: 48,
                color: AppTheme.gray,
              ),
              suffixText: context.l10n.minutesSuffix,
              suffixStyle: AppTheme.outfitLight.copyWith(
                fontSize: 16,
                color: AppTheme.gray,
              ),
            ),
            onSubmitted: (value) {
              final minutes = int.tryParse(value);
              if (minutes != null && minutes > 0) {
                provider.setQuickSelectSlot(index, minutes);
              }
              Navigator.of(ctx).pop();
            },
          ),
        ),
      ),
    );
  }

  String _formatDuration(int millis) {
    final totalSeconds = millis ~/ 1000;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String _formatTime(int millis) {
    // Round up to the nearest second
    final roundedMillis = millis > 0 ? millis + 999 : 0;
    final totalSeconds = roundedMillis ~/ 1000;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String _formatOvertime(int millis) {
    final totalSeconds = millis ~/ 1000;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '+${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
