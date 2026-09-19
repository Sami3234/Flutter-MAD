import 'dart:io';

void main() {
  // ==============================
  // TASK 1: Student Profile Setup
  // ==============================

  print("===== STUDENT PROFILE =====");

  stdout.write("Enter your name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter your age: ");
  int age = int.parse(stdin.readLineSync()!);

  stdout.write("Enter your semester: ");
  int semester = int.parse(stdin.readLineSync()!);

  stdout.write("Enter your balance: ");
  double balance = double.parse(stdin.readLineSync()!);

  stdout.write("Are you a student? (yes/no): ");
  String studentAnswer = stdin.readLineSync()!.toLowerCase();

  bool isStudent = studentAnswer == "yes";

  print("\n===== PROFILE =====");
  print("Name: $name");
  print("Age: $age");
  print("Semester: $semester");
  print("Balance: Rs. $balance");
  print("Student: $isStudent");


  // ==============================
  // TASK 2: Access & Discount
  // ==============================

  print("\n===== ACCESS & DISCOUNT =====");

  double discount = 0;

  if (isStudent && age >= 18) {
    print("Access Granted");

    if (balance >= 1000) {
      discount = 10;
      print("You are eligible for 10% discount.");
    } else {
      discount = 5;
      print("You are eligible for 5% discount.");
    }
  } else {
    print("Access Denied");
    print("No discount available.");
  }


  // ==============================
  // TASK 3: CANTEEN MANAGEMENT
  // ==============================

  print("\n===== CANTEEN MENU =====");

  List<String> menu = [
    "Burger",
    "Pizza",
    "Biryani",
    "Tea",
    "Juice"
  ];

  Map<String, double> prices = {
    "Burger": 300,
    "Pizza": 500,
    "Biryani": 250,
    "Tea": 100,
    "Juice": 150
  };

  for (int i = 0; i < menu.length; i++) {
    print("${i + 1}. ${menu[i]} - Rs. ${prices[menu[i]]}");
  }


  // ==============================
  // ORDER / BILL CALCULATION
  // ==============================

  print("\n===== PLACE YOUR ORDER =====");

  stdout.write("Enter item number (1-5): ");
  int itemNumber = int.parse(stdin.readLineSync()!);

  String selectedItem = menu[itemNumber - 1];

  stdout.write("Enter quantity: ");
  int quantity = int.parse(stdin.readLineSync()!);

  double price = prices[selectedItem]!;
  double total = price * quantity;

  print("\n===== BILL =====");

  print("Student Name: $name");
  print("Item: $selectedItem");
  print("Quantity: $quantity");
  print("Price: Rs. $price");
  print("Total: Rs. $total");

  // Discount calculation

  double discountAmount = total * discount / 100;
  double finalBill = total - discountAmount;

  print("Discount: Rs. $discountAmount");
  print("Final Bill: Rs. $finalBill");


  // ==============================
  // PAYMENT
  // ==============================

  print("\n===== PAYMENT =====");

  if (balance >= finalBill) {
    balance = balance - finalBill;

    print("Payment Successful!");
    print("Remaining Balance: Rs. $balance");
  } else {
    print("Payment Failed!");
    print("Insufficient Balance.");
  }

  print("\n===== THANK YOU =====");
}
