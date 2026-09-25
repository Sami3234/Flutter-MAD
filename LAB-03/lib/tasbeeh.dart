mixin NotificationMixin {
  void triggerVibration() {
    // GUI uses HapticFeedback; console prints this message.
    // ignore: avoid_print
    print('[VIBRATION]: Target Completed!');
  }
}

class Tasbeeh with NotificationMixin {
  final String _dhikrName;
  int _counter;
  final int _target;

  Tasbeeh({
    required String name,
    int target = 33,
  })  : _dhikrName = name,
        _counter = 0,
        _target = target;

  Tasbeeh.subhanAllah()
      : _dhikrName = 'SubhanAllah',
        _counter = 0,
        _target = 33;

  Tasbeeh.alhamdulillah()
      : _dhikrName = 'Alhamdulillah',
        _counter = 0,
        _target = 33;

  Tasbeeh.allahAkBar()
      : _dhikrName = 'Allahu Akbar',
        _counter = 0,
        _target = 34;

  String get dhikrName => _dhikrName;
  int get counter => _counter;
  int get target => _target;
  bool get isComplete => _counter >= _target;

  /// Returns true when the target was just reached on this tap.
  bool increment() {
    if (_counter < _target) {
      _counter++;
      if (_counter == _target) {
        triggerVibration();
        return true;
      }
    }
    return false;
  }

  void reset() {
    _counter = 0;
  }
}
