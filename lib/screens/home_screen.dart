import 'package:flutter/material.dart';
import '../services/card_service.dart';
import '../models/expense_model.dart';
import '../widgets/expense_chart.dart';
import 'wallet_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    Key? key,
    required this.toggleTheme,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardService = CardService();
    final List<Expense> expenses = [
      Expense(category: 'Food', amount: 120.0, date: DateTime.now()),
      Expense(category: 'Transport', amount: 50.0, date: DateTime.now()),
      Expense(category: 'Shopping', amount: 200.0, date: DateTime.now()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment & Expenses'),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: toggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          // FutureBuilder for Saved Cards
          FutureBuilder(
            future: cardService.getCard(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final card = snapshot.data as Map<String, String?>;
              return ListTile(
                leading: const Icon(Icons.credit_card),
                title: Text('Card: ${card['card_number'] ?? 'No card saved'}'),
                subtitle: Text('Expiry: ${card['expiry_date'] ?? 'N/A'}'),
              );
            },
          ),

          const SizedBox(height: 20),

          // Welcome & Navigation Section
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Welcome to Payment App!",
                  style: TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.push(
						  context,
						  MaterialPageRoute(builder: (context) => WalletScreen()),
						),
                  child: const Text("Go to Wallet"),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Expense Chart
          Expanded(
            child: ExpenseChart(expenses: expenses),
          ),
        ],
      ),
    );
  }
}
