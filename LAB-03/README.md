# Digital Tasbeeh Counter Engine (Lab 03)

A digital tasbeeh counter application built with Flutter and Dart for Mobile Application Development (MAD). The project demonstrates core Object-Oriented Programming (OOP) concepts in Dart — including classes, encapsulation with private fields and getters, named constructors, and mixins for notification and haptic vibration feedback — accompanied by an interactive Material 3 graphical interface.

---

## 📿 Dhikr Presets & Targets

| Dhikr | Meaning | Target Count |
| :--- | :--- | :---: |
| **SubhanAllah** | *Glory be to Allah* | `33` |
| **Alhamdulillah** | *All praise is due to Allah* | `33` |
| **Allahu Akbar** | *Allah is the Greatest* | `34` |
| **Custom** | *Custom target specification* | Configurable |

---

## 📸 Application Screenshots

| 1. Dhikr Selection Screen | 2. Tasbeeh Counter Screen |
| :---: | :---: |
| <img width="300" height="400" alt="Screenshot 2026-09-25 111551" src="https://github.com/user-attachments/assets/2b2831ab-8433-4130-8c08-aef60c942cb4" />| <img width="300" height="400" alt="Screenshot 2026-09-25 111609" src="https://github.com/user-attachments/assets/08688e0e-ae8a-444f-9ec0-aba50ad5779c" />
 |
| *Dhikr Cards & Target Selection* | *Interactive Circular Counter & Haptic Feedback* |

<br/>

> [!NOTE]
> Screenshots are placed in the `screenshots/` directory (`screenshots/screen1.png` and `screenshots/screen2.png`).

---

## 📋 Features & Lab Tasks

- **Task 1: Mixin & Notification System**: Implements `NotificationMixin` with `triggerVibration()` method to provide notification feedback when the specified target count is reached.
- **Task 2: Encapsulation & OOP Data Model**: Encapsulates state within the `Tasbeeh` class using private variables (`_dhikrName`, `_counter`, `_target`) and clean public getters (`dhikrName`, `counter`, `target`, `isComplete`).
- **Task 3: Named Constructors**:
  - `Tasbeeh.subhanAllah()`: Initializes tasbeeh with target `33`.
  - `Tasbeeh.alhamdulillah()`: Initializes tasbeeh with target `33`.
  - `Tasbeeh.allahAkBar()`: Initializes tasbeeh with target `34`.
  - Parameterized default constructor for custom dhikr and targets.
- **Task 4: Interactive Flutter GUI**:
  - **Material 3 Theme**: Deep emerald green palette (`#1B5E4B`, `#0F3D32`) with clean cards and typography.
  - **Dhikr Selection Screen**: Card-based interface allowing the user to pick their desired dhikr preset.
  - **Counter Screen**: Circular progress indicator reflecting progress towards the target, large tap target button, reset action, and system haptic feedback (`HapticFeedback.heavyImpact()`).
  - **Completion State**: Alerts the user visually and triggers mixin vibration when target count is achieved.
- **Task 5: Standalone Dart Console Program**: An interactive terminal CLI program in `console_tasbeeh.dart` featuring a selection menu, real-time keyboard counting (`Enter` to count, `r` to reset, `q` to quit), and target validation.

---

## 🚀 How to Run

### Run Flutter Application
```bash
cd LAB-03
flutter run
```

### Run Standalone 
```bash
cd LAB-03
dart run console_tasbeeh.dart
```
