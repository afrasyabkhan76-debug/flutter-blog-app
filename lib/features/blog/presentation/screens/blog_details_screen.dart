import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../comments/presentation/screens/comments_screen.dart';
import '../../../settings/presentation/screens/menu_settings_screen.dart';
import '../../../settings/presentation/screens/night_light_screen.dart';

class BlogDetailsScreen extends StatefulWidget {
  final String title;
  final String author;
  final String subtitle;
  final String readTime;

  const BlogDetailsScreen({
    super.key,
    this.title = 'Why UX Design Is More Important Then UI Design.',
    this.author = 'Mansurul Haque',
    this.subtitle = 'Why You Need UX Design?',
    this.readTime = '7 min',
  });

  @override
  State<BlogDetailsScreen> createState() => _BlogDetailsScreenState();
}

class _BlogDetailsScreenState extends State<BlogDetailsScreen> {
  bool isLiked = false;
  bool isSaved = false;

  void _openComments() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CommentsScreen(),
      ),
    );
  }

  void _openMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => MenuSettingsScreen(
        onDisplaySettings: () {
          Navigator.pop(context);
          _showDisplaySettings();
        },
        onFollow: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Author followed')),
          );
        },
        onBlock: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Author blocked')),
          );
        },
        onReport: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Blog reported')),
          );
        },
      ),
    );
  }

  void _showDisplaySettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const _DisplayQuickSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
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
                        _roundIcon(
                          Icons.chevron_left,
                          () => Navigator.pop(context),
                        ),
                        const Expanded(
                          child: Text(
                            'Blog Post',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        _roundIcon(
                          Icons.more_horiz,
                          _openMenu,
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 19,
                          backgroundColor: Color(0xFF555555),
                          backgroundImage: AssetImage(
                            'lib/assets/images/avatar1.jpg',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.author,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Topic: ${widget.subtitle}',
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        height: 1.35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 13),
                    const Text(
                      'User experience (UX) design is the process designers use to create products that provide meaningful and relevant experiences to users. This involves the design of the entire process of acquiring and integrating the product, including aspects of branding, design, usability and function.',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _articleIllustration(),
                    const SizedBox(height: 17),
                    const Text(
                      'User Experiences Design !',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      'User experience design is the process designers use to create products that provide meaningful and relevant experiences to users. UX design refers to the entire interaction a person has with a product, including the way it looks, feels and works.',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 17),
                    const Text(
                      'Good UX design helps people understand a product, complete tasks easily, and enjoy using it. It combines research, information architecture, visual design and usability testing.',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() => isLiked = !isLiked);
                          },
                          child: Icon(
                            isLiked ? Icons.favorite : Icons.favorite_border,
                            color: isLiked ? Colors.red : Colors.white70,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          '4.2k',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(width: 22),
                        InkWell(
                          onTap: _openComments,
                          child: const Icon(
                            Icons.chat_bubble_outline,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          '140',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(width: 22),
                        const Icon(
                          Icons.send_outlined,
                          color: Colors.white70,
                          size: 18,
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            setState(() => isSaved = !isSaved);
                          },
                          icon: Icon(
                            isSaved ? Icons.bookmark : Icons.bookmark_border,
                            color: Colors.white70,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NightLightScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Open Night Light Article View',
                        style: TextStyle(
                          color: AppColors.green,
                          fontSize: 11,
                        ),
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

  Widget _roundIcon(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }

  Widget _articleIllustration() {
    return Container(
      height: 170,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFD8FFF3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Padding(
          padding: EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: _IllustrationPanel(
                  title: 'WEB\nDESIGNER',
                  icon: Icons.web,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'VS',
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: _IllustrationPanel(
                  title: 'UX\nDESIGNER',
                  icon: Icons.design_services,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IllustrationPanel extends StatelessWidget {
  final String title;
  final IconData icon;

  const _IllustrationPanel({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEEFFF9),
        border: Border.all(color: const Color(0xFF8ACDBB)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Icon(icon, size: 37, color: Colors.black54),
        ],
      ),
    );
  }
}

class _DisplayQuickSheet extends StatelessWidget {
  const _DisplayQuickSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Display Settings',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(
              Icons.brightness_6,
              color: Colors.white,
            ),
            title: const Text(
              'Night Light',
              style: TextStyle(color: Colors.white),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NightLightScreen(),
                ),
              );
            },
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
