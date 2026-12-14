import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../data/profile_data.dart';
import 'my_profile_screen.dart';
import '../../../subscription/presentation/screens/subscription_screen.dart';

class StartProfileScreen extends StatefulWidget {
  const StartProfileScreen({super.key});

  @override
  State<StartProfileScreen> createState() => _StartProfileScreenState();
}

class _StartProfileScreenState extends State<StartProfileScreen> {
  final _nameController = TextEditingController(text: 'Adam Shafi');
  final _usernameController = TextEditingController(text: '@adam007');

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  void _continue() {
    ProfileData.name = _nameController.text.trim().isEmpty
        ? 'Adam Shafi'
        : _nameController.text.trim();

    ProfileData.username = _usernameController.text.trim().isEmpty
        ? '@adam007'
        : _usernameController.text.trim();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const SubscriptionScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 15, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.chevron_left,
                  color: AppColors.secondaryText,
                ),
              ),
              const Spacer(),
              const Text(
                'Start Your Profile',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'This is how you’re displayed in community',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFFE9E9E9),
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      children: [
                        TextField(
                          controller: _nameController,
                          style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 13,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Your Name',
                          ),
                        ),
                        TextField(
                          controller: _usernameController,
                          style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 13,
                          ),
                          decoration: const InputDecoration(
                            hintText: '@username',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                text: 'Continue',
                onPressed: _continue,
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
