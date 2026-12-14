import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../home/presentation/screens/home_screen.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String selectedPlan = 'monthly';

  void _openHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  Widget _planTile({
    required String title,
    required String price,
    required String value,
    required String subtitle,
  }) {
    final selected = selectedPlan == value;

    return GestureDetector(
      onTap: () => setState(() => selectedPlan = value),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 15,
        ),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F8FA),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.chevron_left,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Subscriptions',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _openHome,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 35),
              const AppLogo(size: 60),
              const SizedBox(height: 18),
              const Text(
                'Be our Premium Member',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 9),
              const Text(
                'Cancel at any time, effective at the end of the payment period.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 10,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'By selecting the monthly or annual subscription button below, you agree to start your subscription immediately, and you will be able to withdraw from the contract or receive a refund. You can cancel at any time.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 10,
                  height: 1.6,
                ),
              ),
              const Spacer(),
              _planTile(
                title: 'Monthly',
                price: '\$11.98 / month',
                value: 'monthly',
                subtitle: 'Billed monthly',
              ),
              _planTile(
                title: 'Yearly',
                price: '\$119.98 / year',
                value: 'yearly',
                subtitle: '12 months at \$10.00/month',
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                text: 'Continue',
                onPressed: _openHome,
              ),
              const SizedBox(height: 8),
              const Text(
                'Subscription purchase is a UI demo only.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
