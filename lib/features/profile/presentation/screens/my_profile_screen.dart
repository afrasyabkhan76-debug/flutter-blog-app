import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/profile_data.dart';
import '../../../blog/presentation/screens/blog_details_screen.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  final List<Map<String, String>> posts = const [
    {
      'title': 'End Of The Line For Uber',
      'subtitle': 'Why Uber Is Gone?',
      'time': '7 min',
      'image': 'lib/assets/images/blog1.jpg',
    },
    {
      'title': 'Building Community...',
      'subtitle': 'Why We Need Better Community?',
      'time': '7 min',
      'image': 'lib/assets/images/community.jpg',
    },
    {
      'title': 'Why UX Is More...',
      'subtitle': 'Why You Need UX Design?',
      'time': '7 min',
      'image': 'lib/assets/images/ux_design.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(17, 12, 17, 15),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.chevron_left,
                      color: Colors.white,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      ProfileData.username,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),

            // Profile picture and counts
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 29,
                    backgroundColor: const Color(0xFF555555),
                    child: ClipOval(
                      child: SizedBox(
                        width: 58,
                        height: 58,
                        child: Image.asset(
                          'lib/assets/images/avatar1.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 30,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 22),
                  const Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _ProfileCount(
                          count: '23k',
                          label: 'Followers',
                        ),
                        _ProfileCount(
                          count: '10',
                          label: 'Following',
                        ),
                        _ProfileCount(
                          count: '03',
                          label: 'Posts',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),

            // Name, bio and edit button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ProfileData.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ProfileData.bio,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 32,
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Edit profile demo'),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(
                          color: Color(0xFF555555),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                      ),
                      child: const Text(
                        'Edit',
                        style: TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Divider(color: Color(0xFF292929)),

            const Padding(
              padding: EdgeInsets.fromLTRB(18, 10, 18, 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'POST FROM ADOM',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Posts with actual images
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: posts.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Color(0xFF292929),
                  height: 20,
                ),
                itemBuilder: (context, index) {
                  final post = posts[index];

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlogDetailsScreen(
                            title: post['title']!,
                            author: ProfileData.name,
                            subtitle: post['subtitle']!,
                            readTime: post['time']!,
                          ),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        // Post thumbnail
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            post['image']!,
                            width: 75,
                            height: 65,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 75,
                                height: 65,
                                color: const Color(0xFF303030),
                                child: const Icon(
                                  Icons.article_outlined,
                                  color: Colors.white54,
                                  size: 28,
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post['title']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                post['subtitle']!,
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                'Read Time: ${post['time']}',
                                style: const TextStyle(
                                  color: AppColors.green,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.more_vert,
                          color: Colors.white54,
                          size: 18,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileCount extends StatelessWidget {
  final String count;
  final String label;

  const _ProfileCount({
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}
