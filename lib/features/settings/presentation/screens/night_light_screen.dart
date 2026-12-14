import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class NightLightScreen extends StatefulWidget {
  const NightLightScreen({super.key});

  @override
  State<NightLightScreen> createState() => _NightLightScreenState();
}

class _NightLightScreenState extends State<NightLightScreen> {
  bool nightLight = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: nightLight ? const Color(0xFF171707) : Colors.black,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.chevron_left,
                            color: Color(0xFFD8D8A0),
                          ),
                        ),
                        const Expanded(
                          child: Text(
                            'Blog Post',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFFD8D8A0),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              nightLight = !nightLight;
                            });
                          },
                          icon: const Icon(
                            Icons.brightness_6,
                            color: Color(0xFFD8D8A0),
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: Color(0xFF555544),
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mansurul Haque',
                              style: TextStyle(
                                color: Color(0xFFE5E5C5),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Topic: Why You Need UX In Design?',
                              style: TextStyle(
                                color: Color(0xFFB0B08B),
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 19),
                    const Text(
                      'Why UX Design Is More Important Then UI Design.',
                      style: TextStyle(
                        color: Color(0xFFE9E9C9),
                        fontSize: 19,
                        height: 1.4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 13),
                    const Text(
                      'User experience (UX) design is the process designers use to create products that provide meaningful and relevant experiences to users. This involves the design of the entire process of acquiring and integrating the product, including aspects of branding, design, usability and function.',
                      style: TextStyle(
                        color: Color(0xFFB8B89C),
                        fontSize: 11,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 170,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4F5D0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.web,
                              color: Colors.black54,
                              size: 55,
                            ),
                            SizedBox(width: 22),
                            Text(
                              'VS',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 22),
                            Icon(
                              Icons.design_services,
                              color: Colors.black54,
                              size: 55,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'User Experiences Design !',
                      style: TextStyle(
                        color: Color(0xFFE9E9C9),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'User experience design is the process designers use to create products that provide meaningful and relevant experiences to users. UX design helps make products easy to understand and use. It considers the needs of the audience and makes every interaction more useful.',
                      style: TextStyle(
                        color: Color(0xFFB8B89C),
                        fontSize: 11,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Good design is not only about how a product looks. It is also about how it works and how people feel when they use it.',
                      style: TextStyle(
                        color: Color(0xFFB8B89C),
                        fontSize: 11,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        const Icon(
                          Icons.favorite_border,
                          color: Colors.white70,
                          size: 18,
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          '4.2k',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(width: 20),
                        const Icon(
                          Icons.chat_bubble_outline,
                          color: Colors.white70,
                          size: 17,
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          '140',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.bookmark_border,
                          color: Colors.white70,
                          size: 18,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Night Light preview',
                      style: TextStyle(
                        color: AppColors.green,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
