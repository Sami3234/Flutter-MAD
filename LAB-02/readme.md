# Smart Campus Canteen Engine (Lab 02)

A simple **Dart Console Application** developed for the **Mobile Application Development (MAD)** Lab 02.

This project demonstrates student profile management, access and discount checking, canteen menu management, order processing, and bill calculation using basic Dart programming concepts.
<img width="500" height="500" alt="Screenshot 2026-09-18 103850" src="https://github.com/user-attachments/assets/329ea64d-5325-4dbd-a20c-cb3553e7c9a7" />


---

## 📋 Tasks

### Task 1: Student Profile Setup

The program takes student information from the user and stores it using Dart variables and primitive data types.

The following data is used:

* Student Name
* Student ID
* Email
* Age
* Semester
* Campus Card Balance
* Student Status

Dart data types used:

* `String`
* `int`
* `double`
* `bool`

---

### Task 2: Access & Discount System

The program uses **if-else statements** to check student access and calculate discounts.

* Student status is checked.
* Age is checked.
* Eligible students receive a discount.
* Students with sufficient balance can continue with their order.
* Different discount rates can be applied according to student status.

---

### Task 3: Canteen Management

The canteen menu is managed using Dart collections.

The program uses:

* **List** → Stores food items.
* **Map** → Stores food prices.
* **Map** → Stores order quantities.
* **Set** → Can be used to store unique food categories.

Example menu items:

* Burger
* Pizza
* Biryani
* Tea
* Juice

---

### Task 4: Order & Bill Calculation

The program allows the user to select a food item and enter its quantity.

The bill is calculated using:

```text
Item Price × Quantity = Subtotal
```

After calculating the subtotal, the eligible discount is applied:

```text
Subtotal - Discount = Final Bill
```

The program then checks the student's campus card balance.

If the balance is sufficient:

```text
Payment Successful
```

Otherwise:

```text
Payment Failed
Insufficient Balance
```

---

### Task 5: Complete Dart Console Program

The complete program is available in:

```text
main.dart
```

The program runs directly in the Dart console and includes:

* User input
* Student profile
* Access checking
* Discount calculation
* Canteen menu
* Food selection
* Quantity input
* Bill calculation
* Balance checking
* Payment status
* Remaining balance

---

## ▶️ How to Run

Make sure **Dart SDK** is installed.

Run the program using:

```bash
dart run main.dart
```

Or:

```bash
dart main.dart
```

---

## 💻 Sample Program Flow

```text
===== STUDENT PROFILE =====

Enter your name: M.Sami Ullah
Enter your age: 20
Enter your semester: 4
Enter your balance: 2000
Are you a student? (yes/no): yes

===== ACCESS & DISCOUNT =====
Access Granted
You are eligible for 10% discount.

===== CANTEEN MENU =====
1. Burger - Rs. 300
2. Pizza - Rs. 500
3. Biryani - Rs. 250
4. Tea - Rs. 100
5. Juice - Rs. 150

===== PLACE YOUR ORDER =====
Enter item number (1-5): 2
Enter quantity: 2

===== BILL =====
Student Name: M.Sami Ullah
Item: Pizza
Quantity: 2
Price: Rs. 500
Total: Rs. 1000
Discount: Rs. 100
Final Bill: Rs. 900

===== PAYMENT =====
Payment Successful!
Remaining Balance: Rs. 1100

===== THANK YOU =====
```

---

## 🧑‍💻 Student Information

**Name:** M.Sami Ullah
**Student ID:** FA24-BSE-080
**Course:** Mobile Application Development (MAD)
**Lab:** Lab 02

---

## 🎯 Learning Objectives

This project demonstrates the basic concepts of Dart programming:

* Variables
* Data Types
* User Input
* `if-else`
* `List`
* `Map`
* `Set`
* Loops
* Arithmetic Operations
* Conditional Logic
* Console Output
