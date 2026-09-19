# Smart Campus Canteen Engine (Lab 02)

A smart canteen management application built with Flutter and Dart for Mobile Application Development (MAD). The system handles student authentication, an interactive food menu, dynamic campus discounts, digital card wallet balance/recharge, and real-time order calculation.

---

## 🔐 Login Credentials
- **Email**: `student@gmail.com`
- **Password**: `Student`

---

## 📸 Application Screenshots

| 1. Login Screen | 2. Canteen Menu | 3. Student Profile |
| :---: | :---: | :---: |
| <img src="screenshots/login.jpeg" alt="Login Screen" width="240" /> | <img src="screenshots/Menu.jpeg" alt="Menu Screen" width="240" /> | <img src="screenshots/profile.jpeg" alt="Profile Screen" width="240" /> |
| *Student Authentication* | *Category Chips & Menu Items* | *Student Info & 15% Discount Toggle* |

<br/>

### 💻 Build & Execution Output
<p align="center">
  <img src="screenshots/MDA.png" alt="Build & Terminal Output" width="600" />
</p>

---

## 📋 Features & Tasks

- **Task 1: Student Profile Setup**: Stores student name (`M.Sami Ullah`), ID (`FA24-BSE-080`), email, age, and campus card balance using Dart primitive data types (`String`, `int`, `double`, `bool`).
- **Task 2: Access & Discount System**: Uses `if-else` branching for authentication and applies a 15% discount for hostelite students and 5% for day scholars.
- **Task 3: Canteen Management**: Uses Dart collections — `List` for menu items, `Map` for item pricing and cart quantities, and `Set` for unique categories.
- **Task 4: Order & Bill Calculation**: Computes item subtotal, applies dynamic discount rates, calculates the final payable bill, and handles campus card deductions.
- **Task 5: Complete Dart Console Program**: Standalone executable Dart script in `bin/main.dart` demonstrating the complete ordering logic with formatted receipts.

---

## 🚀 How to Run

### Run Flutter Application
```bash
cd LAB-02
flutter run
```

### Run Standalone Console Engine
```bash
cd LAB-02
dart run bin/main.dart
```
