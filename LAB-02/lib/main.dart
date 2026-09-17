import 'package:flutter/material.dart';

void main() {
  runApp(const SmartCampusCanteenApp());
}

class SmartCampusCanteenApp extends StatelessWidget {
  const SmartCampusCanteenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Campus Canteen Engine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9), // Slate 100
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F766E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF0F766E),
          unselectedItemColor: Color(0xFF64748B),
          elevation: 8,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// =============================================================================
// LOGIN PAGE
// Credentials: student@gmail.com / Student
// =============================================================================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _errorMessage = "";

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Task 2 Concept: if/else Access Verification
    if (email == "student@gmail.com" && password == "Student") {
      setState(() {
        _errorMessage = "";
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
      );
    } else {
      setState(() {
        _errorMessage = "Invalid email or password! Please check credentials.";
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Color(0xFFCCFBF1), // Light Teal
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.restaurant_rounded,
                        size: 48,
                        color: Color(0xFF0F766E),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Campus Canteen',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A), // Dark slate
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Sign in to your canteen account',
                      style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: Color(0xFF0F172A), fontSize: 15),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: 'Email',
                        labelStyle: const TextStyle(color: Color(0xFF475569)),
                        hintText: 'Enter your email',
                        hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                        prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF0F766E)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      style: const TextStyle(color: Color(0xFF0F172A), fontSize: 15),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: 'Password',
                        labelStyle: const TextStyle(color: Color(0xFF475569)),
                        hintText: 'Enter your password',
                        hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF0F766E)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                      ),
                    ),
                    if (_errorMessage.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        _errorMessage,
                        style: const TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0F766E),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _login,
                        child: const Text(
                          'Login',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// MAIN NAVIGATION SCREEN
// =============================================================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // ---------------------------------------------------------------------------
  // TASK 1: Student Profile Setup (Variables & Data Types)
  // ---------------------------------------------------------------------------
  String studentName = "M.Sami Ullah";      // String
  String studentId = "FA24-BSE-080";        // String
  String studentEmail = "student@gmail.com"; // String
  int studentAge = 21;                      // int
  double cardBalance = 750.0;               // double
  bool isRegisteredStudent = true;          // bool
  bool isHostelite = true;                  // bool (hostelite discount)

  // ---------------------------------------------------------------------------
  // TASK 3: Canteen Management (Collections: List, Map, Set)
  // ---------------------------------------------------------------------------
  final List<Map<String, dynamic>> menuItems = [
    {"name": "Chicken Biryani", "category": "Meals", "price": 220.0, "icon": Icons.rice_bowl},
    {"name": "Zinger Burger", "category": "Fast Food", "price": 280.0, "icon": Icons.lunch_dining},
    {"name": "Crispy Samosa", "category": "Snacks", "price": 35.0, "icon": Icons.bakery_dining},
    {"name": "Doodh Patti Chai", "category": "Beverages", "price": 45.0, "icon": Icons.local_cafe},
    {"name": "Fresh Orange Juice", "category": "Beverages", "price": 90.0, "icon": Icons.local_bar},
  ];

  final Set<String> categories = {"All", "Meals", "Fast Food", "Snacks", "Beverages"};
  String selectedCategory = "All";

  final Map<String, int> cart = {};
  final List<String> orderHistory = [];

  // ---------------------------------------------------------------------------
  // TASK 2: Access & Discount System (if / else)
  // ---------------------------------------------------------------------------
  double getDiscountRate() {
    if (isHostelite) {
      return 0.15; // 15% Hostelite Discount
    } else {
      return 0.05; // 5% Day Scholar Discount
    }
  }

  String getDiscountTitle() {
    if (isHostelite) {
      return "Hostelite (15% OFF)";
    } else {
      return "Day Scholar (5% OFF)";
    }
  }

  // ---------------------------------------------------------------------------
  // TASK 4: Order / Bill Calculation
  // ---------------------------------------------------------------------------
  double calculateSubtotal() {
    double total = 0.0;
    cart.forEach((itemName, qty) {
      final item = menuItems.firstWhere((element) => element["name"] == itemName);
      total += (item["price"] as double) * qty;
    });
    return total;
  }

  void addToCart(String itemName) {
    setState(() {
      cart[itemName] = (cart[itemName] ?? 0) + 1;
    });
  }

  void removeFromCart(String itemName) {
    if (!cart.containsKey(itemName)) return;
    setState(() {
      if (cart[itemName]! > 1) {
        cart[itemName] = cart[itemName]! - 1;
      } else {
        cart.remove(itemName);
      }
    });
  }

  // Navbar Recharge Dialog
  void showRechargeDialog() {
    final TextEditingController amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.account_balance_wallet, color: Color(0xFF0F766E)),
            SizedBox(width: 8),
            Text(
              'Recharge Card',
              style: TextStyle(fontSize: 18, color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Balance: Rs. ${cardBalance.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF334155)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              autofocus: true,
              style: const TextStyle(color: Color(0xFF0F172A), fontSize: 16),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                labelText: 'Enter Amount',
                labelStyle: const TextStyle(color: Color(0xFF475569)),
                prefixText: 'Rs. ',
                prefixStyle: const TextStyle(color: Color(0xFF0F766E), fontWeight: FontWeight.bold),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF64748B))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F766E),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final text = amountController.text.trim();
              final amount = double.tryParse(text);
              if (amount != null && amount > 0) {
                setState(() {
                  cardBalance += amount;
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Recharged Rs. ${amount.toStringAsFixed(0)} successfully!'),
                    backgroundColor: const Color(0xFF0F766E),
                  ),
                );
              }
            },
            child: const Text('Recharge', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // Checkout Payment
  void processPayment() {
    double subtotal = calculateSubtotal();
    if (subtotal <= 0) return;

    double discount = subtotal * getDiscountRate();
    double finalBill = subtotal - discount;

    if (cardBalance >= finalBill) {
      setState(() {
        cardBalance -= finalBill;
        orderHistory.add(
          "Paid Rs. ${finalBill.toStringAsFixed(2)} (${cart.values.fold(0, (a, b) => a + b)} items - ${getDiscountTitle()})",
        );
        cart.clear();
      });

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text(
                'Payment Successful',
                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Subtotal: Rs. ${subtotal.toStringAsFixed(2)}',
                style: const TextStyle(color: Color(0xFF334155), fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                'Discount: -Rs. ${discount.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.green, fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const Divider(height: 16),
              Text(
                'Total Paid: Rs. ${finalBill.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  color: Color(0xFF0F766E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Remaining Balance: Rs. ${cardBalance.toStringAsFixed(2)}',
                style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0F766E),
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    } else {
      double shortage = finalBill - cardBalance;
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Low Balance',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
          content: Text(
            'Your card balance is Rs. ${cardBalance.toStringAsFixed(2)}.\nYou need Rs. ${shortage.toStringAsFixed(2)} more.',
            style: const TextStyle(color: Color(0xFF334155)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close', style: TextStyle(color: Color(0xFF64748B))),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0F766E),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(ctx);
                showRechargeDialog();
              },
              child: const Text('Recharge', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    }
  }

  // Page 1: Canteen Menu & Ordering (Task 3 & 4)
  Widget _buildMenuPage() {
    final filtered = selectedCategory == "All"
        ? menuItems
        : menuItems.where((i) => i["category"] == selectedCategory).toList();

    double subtotal = calculateSubtotal();
    double discount = subtotal * getDiscountRate();
    double finalBill = subtotal - discount;

    return Column(
      children: [
        // Category Filter Chips
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: categories.map((cat) {
              final isSel = selectedCategory == cat;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(
                    cat,
                    style: TextStyle(
                      color: isSel ? Colors.white : const Color(0xFF1E293B),
                      fontWeight: isSel ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                  selected: isSel,
                  selectedColor: const Color(0xFF0F766E),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: isSel ? const Color(0xFF0F766E) : const Color(0xFFCBD5E1),
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = cat;
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ),

        // Menu Items List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              final name = item["name"] as String;
              final price = item["price"] as double;
              final qty = cart[name] ?? 0;

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFCCFBF1),
                    child: Icon(item["icon"] as IconData, color: const Color(0xFF0F766E)),
                  ),
                  title: Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                      fontSize: 15,
                    ),
                  ),
                  subtitle: Text(
                    'Rs. ${price.toStringAsFixed(0)} • ${item["category"]}',
                    style: const TextStyle(color: Color(0xFF475569), fontSize: 13),
                  ),
                  trailing: qty == 0
                      ? ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F766E),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                          ),
                          onPressed: () => addToCart(name),
                          child: const Text(
                            'Add',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        )
                      : Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFCCFBF1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 16, color: Color(0xFF0F766E)),
                                onPressed: () => removeFromCart(name),
                              ),
                              Text(
                                '$qty',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0F766E),
                                  fontSize: 14,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 16, color: Color(0xFF0F766E)),
                                onPressed: () => addToCart(name),
                              ),
                            ],
                          ),
                        ),
                ),
              );
            },
          ),
        ),

        // Bottom Checkout Bar (Pay Button)
        if (cart.isNotEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Total: Rs. ${finalBill.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F766E),
                        ),
                      ),
                      Text(
                        'Saved Rs. ${discount.toStringAsFixed(2)} (${getDiscountTitle()})',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F766E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: processPayment,
                    child: const Text(
                      'Pay',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // Page 2: Student Profile (Task 1 & Task 2)
  Widget _buildProfilePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Profile Card
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 36,
                    backgroundColor: Color(0xFF0F766E),
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    studentName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  Text(
                    studentId,
                    style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Email:', style: TextStyle(color: Color(0xFF475569))),
                      Text(
                        studentEmail,
                        style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0F172A)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Age:', style: TextStyle(color: Color(0xFF475569))),
                      Text(
                        '$studentAge years',
                        style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0F172A)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Card Balance:', style: TextStyle(color: Color(0xFF475569))),
                      Text(
                        'Rs. ${cardBalance.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F766E),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Discount Status Setting (Task 2)
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Campus Privileges',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Hostelite Resident',
                      style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0F172A)),
                    ),
                    subtitle: Text(
                      isHostelite
                          ? '15% discount applied to all orders'
                          : '5% day scholar discount applied',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                    ),
                    value: isHostelite,
                    activeThumbColor: const Color(0xFF0F766E),
                    onChanged: (val) {
                      setState(() {
                        isHostelite = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Logout Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red.shade700,
                side: BorderSide(color: Colors.red.shade300),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  // Page 3: Orders History Page
  Widget _buildOrdersPage() {
    return orderHistory.isEmpty
        ? const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.receipt_long_outlined, size: 56, color: Color(0xFF94A3B8)),
                SizedBox(height: 8),
                Text(
                  'No orders placed yet',
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 15),
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orderHistory.length,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Icon(Icons.check, color: Colors.white),
                  ),
                  title: Text(
                    orderHistory[index],
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                  ),
                  subtitle: Text(
                    'Order #${1001 + index} • Completed',
                    style: const TextStyle(color: Color(0xFF64748B)),
                  ),
                ),
              );
            },
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: Text(
          _currentIndex == 0
              ? 'Campus Canteen'
              : _currentIndex == 1
                  ? 'Student Profile'
                  : 'Order History',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0F766E),
        foregroundColor: Colors.white,
        actions: [
          // Navbar Recharge Button
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
            onPressed: showRechargeDialog,
            icon: const Icon(Icons.add, size: 16, color: Colors.white),
            label: Text(
              '+ Rs. ${cardBalance.toStringAsFixed(0)}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: _currentIndex == 0
          ? _buildMenuPage()
          : _currentIndex == 1
              ? _buildProfilePage()
              : _buildOrdersPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF0F766E),
        unselectedItemColor: const Color(0xFF64748B),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
        ],
      ),
    );
  }
}
