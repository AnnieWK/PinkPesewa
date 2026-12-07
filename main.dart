import 'package:flutter/material.dart';

import 'send_money_screen.dart';

void main() => runApp(const KudiLinkApp());

// ---- Brand variant, chosen at build time ----
//   flutter run                            -> KudiLink   (navy + amber)
//   flutter run --dart-define=BRAND=pink   -> PinkPesewa (rose + amber)
const bool kPink = String.fromEnvironment('BRAND') == 'pink';
const String kBrandName = kPink ? 'PinkPesewa' : 'KudiLink';
const String kBrandInitial = kPink ? 'P' : 'K';
const String kCustomerName = kPink ? 'Annabel' : 'Akosua Mensah';

// ---- App-wide colour palette (matches the design brief) ----
class AppColors {
  static const navy = kPink ? Color(0xFFC2185B) : Color(0xFF002060); // brand / trust
  static const amber = Color(0xFFD4A017); // standout: Apply for Loan
  static const green = Color(0xFF1E7D32); // healthy savings
  static const orange = Color(0xFFE07B00); // repayment action
  static const red = Color(0xFFC62828); // overdue loan
  static const paper = kPink ? Color(0xFFFDF1F6) : Color(0xFFF4F7FA); // high-contrast background
  static const wine = Color(0xFF3D0A24); // dark text on amber for the pink brand
  static const onAmber = kPink ? wine : navy; // text/icons drawn on amber
  static const grey = Color(0xFF5A6B7A);
}

class KudiLinkApp extends StatelessWidget {
  const KudiLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$kBrandName Kiosk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Calibri', scaffoldBackgroundColor: AppColors.paper),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Helper: shows a simple confirmation when a button is tapped.
  void _onAction(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              _buildInstructionBar(),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---- ACCOUNTS GROUP (separate from actions) ----
                    _sectionLabel('YOUR ACCOUNTS'),
                    const SizedBox(height: 10),
                    _balanceCard(
                      label: 'Savings Balance',
                      amount: 'GH\u20B5 4,280.00',
                      tag: 'HEALTHY',
                      color: AppColors.green,
                      bg: const Color(0xFFE4F1E6),
                    ),
                    const SizedBox(height: 14),
                    _balanceCard(
                      label: 'Loan Balance',
                      amount: 'GH\u20B5 1,150.00',
                      tag: 'OVERDUE \u2022 REPAY SOON',
                      color: AppColors.red,
                      bg: const Color(0xFFFBE4E4),
                    ),
                    const SizedBox(height: 24),

                    // ---- ACTIONS GROUP ----
                    _sectionLabel('WHAT WOULD YOU LIKE TO DO?'),
                    const SizedBox(height: 12),
                    _actionButton(
                      context,
                      icon: Icons.bar_chart,
                      title: 'Check Balance',
                      subtitle: 'View savings & loan details',
                      bg: AppColors.green,
                      fg: Colors.white,
                    ),
                    const SizedBox(height: 14),
                    _actionButton(
                      context,
                      icon: Icons.account_balance_wallet,
                      title: 'Apply for Loan',
                      subtitle: 'Quick approval at your branch',
                      bg: AppColors.amber,
                      fg: AppColors.onAmber,
                    ),
                    const SizedBox(height: 14),
                    _actionButton(
                      context,
                      icon: Icons.payments,
                      title: 'Make Repayment',
                      subtitle: 'Pay down your outstanding loan',
                      bg: AppColors.orange,
                      fg: Colors.white,
                    ),
                    const SizedBox(height: 14),
                    _actionButton(
                      context,
                      icon: Icons.send,
                      title: 'Send Money',
                      subtitle: 'Transfer to another account',
                      bg: AppColors.navy,
                      fg: Colors.white,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const SendMoneyScreen(recipient: 'Kofi Mensah'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // ---- Header with logo, brand name, and welcome ----
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: AppColors.navy),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.amber,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(
                  child: Text(kBrandInitial,
                      style: TextStyle(
                          color: AppColors.onAmber,
                          fontSize: 26,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(kBrandName,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  Text('Microfinance Self-Service',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ],
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Welcome back,',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text(kCustomerName,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // ---- Instruction bar ----
  Widget _buildInstructionBar() {
    return Container(
      width: double.infinity,
      color: AppColors.navy,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: const Text(
        'Tap any button to continue',
        textAlign: TextAlign.center,
        style: TextStyle(
            color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ---- Small uppercase section label ----
  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.grey,
        fontSize: 13,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  // ---- A coloured balance card ----
  Widget _balanceCard({
    required String label,
    required String amount,
    required String tag,
    required Color color,
    required Color bg,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 6, backgroundColor: color),
              const SizedBox(width: 8),
              Text(label,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          Text(amount,
              style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(tag,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: color,
                  letterSpacing: 0.5)),
        ],
      ),
    );
  }

  // ---- A large tappable action button ----
  Widget _actionButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color bg,
    required Color fg,
    VoidCallback? onTap,
  }) {
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap ?? () => _onAction(context, '$title tapped'),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: fg, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(
                            color: fg,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Text(subtitle,
                        style: TextStyle(
                            color: fg.withOpacity(0.9), fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---- Footer ----
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFD7DEE6))),
      ),
      child: const Text(
        kPink
            ? 'Connected to Central Banking System \u2022 Branch: Teshie-Nungua \u2022 PinkPesewa'
            : 'Connected to Central Banking System \u2022 Branch: Teshie-Nungua',
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.grey, fontSize: 12),
      ),
    );
  }
}