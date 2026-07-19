import 'dart:async';
import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../services/trivia_progress_service.dart';

/// Cronômetro/contagem regressiva da viagem. A duração é editável e o
/// timer pode ser iniciado, pausado e reiniciado a qualquer momento.
/// O estado é persistido para sobreviver ao fechamento do app.
class TripTimerProvider extends ChangeNotifier {
  TripTimerProvider() {
    _load();
  }

  static const _kDurationSeconds = 'trip_duration_seconds';
  static const _kRemainingSeconds = 'trip_remaining_seconds';
  static const _kEndEpochMs = 'trip_end_epoch_ms';
  static const _kRunning = 'trip_running';
  static const _kLabel = 'trip_label';
  static const _defaultDurationSeconds = 6 * 3600;
  static const _defaultLabel = 'Ida';

  Timer? _ticker;

  int durationSeconds = _defaultDurationSeconds;
  int remainingSeconds = _defaultDurationSeconds;
  bool isRunning = false;
  String label = _defaultLabel;

  Duration get remaining => Duration(seconds: remainingSeconds.clamp(0, 1 << 30));
  bool get isFinished => remainingSeconds <= 0;

  void _load() {
    final box = StorageService.settingsBox;
    durationSeconds = box.get(_kDurationSeconds, defaultValue: _defaultDurationSeconds) as int;
    isRunning = box.get(_kRunning, defaultValue: false) as bool;
    label = box.get(_kLabel, defaultValue: _defaultLabel) as String;

    if (isRunning) {
      final endEpoch = box.get(_kEndEpochMs) as int?;
      if (endEpoch != null) {
        final remainingMs = endEpoch - DateTime.now().millisecondsSinceEpoch;
        remainingSeconds = (remainingMs / 1000).ceil();
        if (remainingSeconds <= 0) {
          remainingSeconds = 0;
          isRunning = false;
        } else {
          _startTicker();
        }
      } else {
        isRunning = false;
      }
    } else {
      remainingSeconds =
          box.get(_kRemainingSeconds, defaultValue: durationSeconds) as int;
    }
  }

  void _persist() {
    final box = StorageService.settingsBox;
    box.put(_kDurationSeconds, durationSeconds);
    box.put(_kRemainingSeconds, remainingSeconds);
    box.put(_kRunning, isRunning);
    box.put(_kLabel, label);
    if (isRunning) {
      final endEpoch = DateTime.now()
          .add(Duration(seconds: remainingSeconds))
          .millisecondsSinceEpoch;
      box.put(_kEndEpochMs, endEpoch);
    }
  }

  void setDuration(Duration duration) {
    _ticker?.cancel();
    isRunning = false;
    durationSeconds = duration.inSeconds;
    remainingSeconds = duration.inSeconds;
    _persist();
    notifyListeners();
  }

  void setLabel(String newLabel) {
    if (newLabel != label) {
      // Nova perna da viagem (Ida/Volta): libera as perguntas de Trivia
      // já vistas para aparecerem de novo.
      TriviaProgressService.reset();
    }
    label = newLabel;
    _persist();
    notifyListeners();
  }

  void start() {
    if (remainingSeconds <= 0) return;
    isRunning = true;
    _persist();
    _startTicker();
    notifyListeners();
  }

  void pause() {
    _ticker?.cancel();
    isRunning = false;
    _persist();
    notifyListeners();
  }

  void reset() {
    _ticker?.cancel();
    isRunning = false;
    remainingSeconds = durationSeconds;
    _persist();
    notifyListeners();
  }

  /// Volta duração, rótulo (Ida) e estado do cronômetro para os valores
  /// padrão, como se a viagem nunca tivesse sido configurada.
  void resetToDefault() {
    _ticker?.cancel();
    isRunning = false;
    durationSeconds = _defaultDurationSeconds;
    remainingSeconds = _defaultDurationSeconds;
    label = _defaultLabel;
    _persist();
    notifyListeners();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      remainingSeconds -= 1;
      if (remainingSeconds <= 0) {
        remainingSeconds = 0;
        isRunning = false;
        _ticker?.cancel();
        _persist();
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
