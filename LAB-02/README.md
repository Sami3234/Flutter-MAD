# Smart Campus Canteen Engine (Lab 02)

A smart canteen management application built with Flutter and Dart for Mobile Application Development (MAD). The system handles student authentication, an interactive food menu, dynamic campus discounts, digital card wallet balance/recharge, and real-time order calculation.

---

## 🔐 Login Credentials
- **Email**: `student@gmail.com`
- **Password**: `Student`

---

## 📸 Application Screenshots

> Save your screen images inside the [`screenshots/`](screenshots/) folder with the names below:

| 1. Login Screen | 2. Canteen Menu |
| :---: | :---: |
| ![Login Screen](screenshots/login_screen.png) | ![Menu Screen](screenshots/menu_screen.png) |
| *Student Authentication* | *Menu Catalog with Category Filter Chips* |

| 3. Wallet Recharge Dialog | 4. Payment & Order Receipt |
| :---: | :---: |
| ![Recharge Dialog](screenshots/recharge_dialog.png) | ![Payment Success](screenshots/payment_success.png) |
| *Card Balance Top-Up via Navbar* | *Bill Calculation & Receipt Summary* |

| 5. Student Profile | 6. Order History |
| :---: | :---: |
| ![Profile Screen](screenshots/profile_screen.png) | ![Order History](screenshots/orders_screen.png) |
| *Student Info & Discount Tier Switch* | *Log of Placed Orders* |

| 7. Dart Console Output |
| :---: |
| ![Console Output](screenshots/console_output.png) |
| *Standalone Terminal Runner* |

---

## 📋 Features & Tasks

- **Task 1: Student Profile Setup**: Stores student name, ID, email, age, and campus card balance using Dart data types (`String`, `int`, `double`, `bool`).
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
