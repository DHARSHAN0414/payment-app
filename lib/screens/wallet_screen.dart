import 'package:flutter/material.dart';
import 'add_money_screen.dart';

class WalletScreen extends StatelessWidget {
  final double balance = 1200.00;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Wallet")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Balance: ₹$balance", style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
				context,
				MaterialPageRoute(builder: (context) => AddMoneyScreen()),
			),
              child: Text("Add Money"),
            ),
          ],
        ),
      ),
    );
  }
}
