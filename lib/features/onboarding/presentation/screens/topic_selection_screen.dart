import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/primary_button.dart';
import 'welcome_screen.dart';

class TopicSelectionScreen extends StatefulWidget {
  const TopicSelectionScreen({super.key});

  @override
  State<TopicSelectionScreen> createState() => _TopicSelectionScreenState();
}

class _TopicSelectionScreenState extends State<TopicSelectionScreen> {
  final List<String> topics = const [
    'UI Design',
    'UX Design',
    'Blog Design',
    'Visual Design',
    'Motion',
    'Graphic',
    'Typography',
    '3D',
    'Icon',
    'News',
    'Business',
    'Sports',
    'Fashion',
    'Technology',
    'Health',
    'Shopping',
    'Music',
    'Video',
    'Recipe',
    'Fun',
    'Entertainment',
    'Creative',
  ];

  final Set<String> selectedTopics = {};

  bool get canContinue => selectedTopics.isNotEmpty;

  void toggleTopic(String topic) {
    setState(() {
      if (selectedTopics.contains(topic)) {
        selectedTopics.remove(topic);
      } else {
        selectedTopics.add(topic);
      }
    });
  }

  void continueToNextScreen() {
    if (!canContinue) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const WelcomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const AppLogo(size: 30),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WelcomeScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Pick Topic to Start\nReading...',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 21,
                  height: 1.25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 22),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 7,
                    runSpacing: 9,
                    children: topics.map((topic) {
                      final isSelected = selectedTopics.contains(topic);

                      return GestureDetector(
                        onTap: () => toggleTopic(topic),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.yellow
                                : const Color(0xFFF4F5F6),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.yellow
                                  : const Color(0xFFE8E8E8),
                            ),
                          ),
                          child: Text(
                            topic,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                text: 'Continue',
                onPressed: canContinue ? continueToNextScreen : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
