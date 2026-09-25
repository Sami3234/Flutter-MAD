import 'dart:io';

mixin NotificationMixin {
  void triggerVibration() {
    print("[VIBRATION]: Target Completed!");
  }
}

class Tasbeeh with NotificationMixin {
  String _dhikrName;
  int _counter;
  int _target;

  Tasbeeh({
    required String name,
    int target = 33,
  })  : _dhikrName = name,
        _counter = 0,
        _target = target;

  Tasbeeh.subhanAllah()
      : _dhikrName = "SubhanAllah",
        _counter = 0,
        _target = 33;

  Tasbeeh.alhamdulillah()
      : _dhikrName = "Alhamdulillah",
        _counter = 0,
        _target = 33;

  Tasbeeh.allahAkBar()
      : _dhikrName = "Allahu Akbar",
        _counter = 0,
        _target = 34;

  String get dhikrName => _dhikrName;
  int get counter => _counter;
  int get target => _target;

  void increment() {
    if (_counter < _target) {
      _counter++;

      if (_counter == _target) {
        print("\nTarget Reached for $_dhikrName!");
        triggerVibration();
      }
    } else {
      print("Target already completed!");
    }
  }

  void reset() {
    _counter = 0;
  }
}

void main() {
  print("=== DIGITAL TASBEEH ===");
  print("Select a Tasbeeh:");
  print("1. SubhanAllah");
  print("2. Alhamdulillah");
  print("3. Allahu Akbar");
  print("Enter q to quit:");

  final choice = stdin.readLineSync()?.trim().toLowerCase();

  if (choice == "q" || choice == null) {
    print("Tasbeeh Ended.");
    return;
  }

  Tasbeeh? tasbeeh;

  switch (choice) {
    case "1":
      tasbeeh = Tasbeeh.subhanAllah();
      break;
    case "2":
      tasbeeh = Tasbeeh.alhamdulillah();
      break;
    case "3":
      tasbeeh = Tasbeeh.allahAkBar();
      break;
    default:
      print("Invalid selection!");
      return;
  }

  print("\nSelected: ${tasbeeh.dhikrName}");
  print("Target: ${tasbeeh.target}");
  print("Press Enter to count, r to reset, q to quit.");

  while (true) {
    print("\nCurrent Count: ${tasbeeh.counter}");

    final input = stdin.readLineSync();

    if (input == null || input.trim().toLowerCase() == "q") {
      print("Tasbeeh Ended.");
      break;
    } else if (input.trim().toLowerCase() == "r") {
      tasbeeh.reset();
      print("Tasbeeh Reset!");
    } else if (input.trim().isEmpty) {
      tasbeeh.increment();
    } else {
      print("Only Enter, r, or q is allowed.");
    }
  }
}
