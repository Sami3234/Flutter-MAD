// =======================================================
// Project Name: Smart Campus Canteen Engine
// Course: Mobile Application Development (Lab 02)
// Tasks:
//   Task-1: Student profile setup (Variables & Data types)
//   Task-2: Access & Discount System (if / else)
//   Task-3: Canteen Management (Collections)
//   Task-4: Order / Bill Calculation
//   Task-5: Complete Dart Console Program
// =======================================================

// Function for Task 2: Access Check
bool checkCanteenAccess(bool isRegistered) {
  if (isRegistered) {
    return true;
  } else {
    return false;
  }
}

// Function for Task 2: Discount Rate using if-else
double calculateDiscountRate(bool isHostelite) {
  if (isHostelite) {
    return 0.15; // 15% discount for hostelite students
  } else {
    return 0.05; // 5% discount for day scholars
  }
}

// Function for Task 2: Discount Label
String getDiscountTitle(bool isHostelite) {
  if (isHostelite) {
    return "Hostelite Special (15%)";
  } else {
    return "Day Scholar Discount (5%)";
  }
}

void main() {
  print('====================================================');
  print('          SMART CAMPUS CANTEEN ENGINE               ');
  print('====================================================\n');

  // -----------------------------------------------------
  // TASK 1: Student Profile Setup (Variables & Data Types)
  // -----------------------------------------------------
  print('--- TASK 1: Student Profile Setup ---');
  String studentName = "Ali Khan";          // String: text data
  String studentId = "FA21-BCS-045";        // String: alphanumeric ID
  int studentAge = 21;                      // int: whole number
  double campusCardBalance = 650.0;         // double: decimal / price
  bool isRegisteredStudent = true;          // bool: true / false
  bool isHostelite = true;                  // bool: hostel status

  print('Student Name    : $studentName');
  print('Student ID      : $studentId');
  print('Student Age     : $studentAge');
  print('Card Balance    : Rs. ${campusCardBalance.toStringAsFixed(2)}');
  print('Registered      : $isRegisteredStudent');
  print('Hostelite Status: $isHostelite\n');

  // -----------------------------------------------------
  // TASK 2: Access & Discount System (if / else)
  // -----------------------------------------------------
  print('--- TASK 2: Access & Discount System ---');

  // 1. Access Check using if-else
  bool hasAccess = checkCanteenAccess(isRegisteredStudent);
  if (hasAccess) {
    print('>> Access Granted: Welcome to Canteen, $studentName!');
  } else {
    print('>> Access Denied: Only registered students allowed.');
  }

  // 2. Discount Rate using if-else
  double discountRate = calculateDiscountRate(isHostelite);
  String discountCategory = getDiscountTitle(isHostelite);

  print('Eligible Discount: $discountCategory\n');

  // -----------------------------------------------------
  // TASK 3: Canteen Management (Collections)
  // -----------------------------------------------------
  print('--- TASK 3: Canteen Management (Collections) ---');

  // 1. List: Ordered list of food items
  List<String> menuItems = [
    "Chicken Biryani",
    "Zinger Burger",
    "Samosa",
    "Chai",
    "Fresh Juice"
  ];

  // 2. Map: Key-Value pairs (item name -> price)
  Map<String, double> menuPrices = {
    "Chicken Biryani": 220.0,
    "Zinger Burger": 280.0,
    "Samosa": 35.0,
    "Chai": 40.0,
    "Fresh Juice": 90.0,
  };

  // 3. Set: Unique categories of food
  Set<String> foodCategories = {
    "Main Course",
    "Fast Food",
    "Snacks",
    "Hot Drinks",
    "Cold Drinks"
  };

  print('Available Categories (${foodCategories.length}): ${foodCategories.join(", ")}');
  print('Current Menu & Prices:');
  for (int i = 0; i < menuItems.length; i++) {
    String item = menuItems[i];
    print('  ${i + 1}. $item - Rs. ${menuPrices[item]}');
  }
  print('');

  // -----------------------------------------------------
  // TASK 4: Order / Bill Calculation
  // -----------------------------------------------------
  print('--- TASK 4: Order / Bill Calculation ---');

  // Selected items in order
  List<String> orderItems = ["Chicken Biryani", "Chai", "Samosa"];
  print('Selected Order  : ${orderItems.join(", ")}');

  // Calculate Subtotal using loop
  double subtotal = 0.0;
  for (var item in orderItems) {
    if (menuPrices.containsKey(item)) {
      subtotal += menuPrices[item]!;
    }
  }

  // Calculate Discount and Total Bill
  double discountAmount = subtotal * discountRate;
  double finalBill = subtotal - discountAmount;

  print('Subtotal        : Rs. ${subtotal.toStringAsFixed(2)}');
  print('Discount ($discountCategory): -Rs. ${discountAmount.toStringAsFixed(2)}');
  print('Final Total Bill: Rs. ${finalBill.toStringAsFixed(2)}');

  // Deduct from card balance
  if (campusCardBalance >= finalBill) {
    campusCardBalance -= finalBill;
    print('>> Payment Successful via Campus Card!');
    print('Remaining Balance: Rs. ${campusCardBalance.toStringAsFixed(2)}');
  } else {
    double shortage = finalBill - campusCardBalance;
    print('>> Payment Failed: Insufficient card balance!');
    print('Please recharge Rs. ${shortage.toStringAsFixed(2)} to complete order.');
  }

  // -----------------------------------------------------
  // TASK 5: Complete Dart Console Program Receipt
  // -----------------------------------------------------
  print('\n====================================================');
  print('           ORDER SUMMARY RECEIPT                    ');
  print('====================================================');
  print('Customer        : $studentName ($studentId)');
  print('Items Ordered   : ${orderItems.length}');
  for (var item in orderItems) {
    print(' - $item : Rs. ${menuPrices[item]}');
  }
  print('----------------------------------------------------');
  print('Total Paid      : Rs. ${finalBill.toStringAsFixed(2)}');
  print('Card Balance Left: Rs. ${campusCardBalance.toStringAsFixed(2)}');
  print('Status          : Completed Successfully');
  print('Thank you for using Smart Campus Canteen Engine!');
  print('====================================================');
}
