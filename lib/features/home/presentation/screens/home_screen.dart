import 'package:flutter/material.dart';

import '../../../../core/constants/app_images.dart';
import '../../../blog/presentation/screens/blog_details_screen.dart';
import '../../../profile/presentation/screens/my_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedTopic = 'UI Design';
  bool topicFilterApplied = false;
  String sortBy = 'Default';

  final Set<String> bookmarkedPosts = {};

  final List<String> topics = [
    'UI Design',
    'UX Design',
    'Visual Design',
    'Business',
    'Technology',
    'Fashion',
  ];

  final List<Map<String, String>> posts = [
    {
      'author': 'Mansur Haque',
      'avatar': AppImages.avatar1,
      'date': 'Date: 8/18/2021',
      'topic': 'Why You Need UX In Design?',
      'category': 'UI Design',
      'title': 'Why UX Design Is More Important Then UI Design.',
      'subtitle': 'Why You Need UX In Design?',
      'description':
          'As a founder of UI/UX I discover the importance of user experience.',
      'time': '5 min',
      'image': AppImages.blog1,
    },
    {
      'author': 'Wahab Khan',
      'avatar': AppImages.avatar3,
      'date': 'Date: 8/18/2021',
      'topic': 'Business In Design & Text',
      'category': 'Business',
      'title': 'Revealing The Uniqueness Of Your Business In Design & Text',
      'subtitle': 'Why You Need Uniqueness Of Your Business',
      'description':
          'I just discover that we all need something unique in business.',
      'time': '10 min',
      'image': AppImages.blog2,
    },
    {
      'author': 'Ahnaf Irfan',
      'avatar': AppImages.avatar4,
      'date': 'Date: 8/18/2021',
      'topic': 'Improve Your Visual Design',
      'category': 'Visual Design',
      'title': 'How To Make Your Visual Design Better!',
      'subtitle': 'Why You Need Visual Design?',
      'description':
          'As a visual designer I experience that good design matters.',
      'time': '7 min',
      'image': AppImages.blog3,
    },
    {
      'author': 'Sami Ahmed',
      'avatar': AppImages.avatar2,
      'date': 'Date: 8/18/2021',
      'topic': 'Building Community',
      'category': 'UX Design',
      'title': 'Building Community Together',
      'subtitle': 'Why Building Better Community?',
      'description': 'Working together helps create a better design community.',
      'time': '7 min',
      'image': AppImages.community,
    },
    {
      'author': 'Adam Shafi',
      'avatar': AppImages.avatar3,
      'date': 'Date: 8/18/2021',
      'topic': 'Visual Design',
      'category': 'Technology',
      'title': 'Why Visual Design Matters',
      'subtitle': 'Learn More About Visual Design',
      'description': 'Visual design makes digital experiences more attractive.',
      'time': '6 min',
      'image': AppImages.visualDesign,
    },
  ];

  List<Map<String, String>> get displayedPosts {
    List<Map<String, String>> result = List.from(posts);

    // Filter posts when the user selects a topic.
    if (topicFilterApplied) {
      result =
          result.where((post) => post['category'] == selectedTopic).toList();
    }

    // Sort posts.
    if (sortBy == 'Title A-Z') {
      result.sort(
        (a, b) => a['title']!.compareTo(b['title']!),
      );
    } else if (sortBy == 'Title Z-A') {
      result.sort(
        (a, b) => b['title']!.compareTo(a['title']!),
      );
    } else if (sortBy == 'Reading Time') {
      result.sort((a, b) {
        final aTime = int.parse(a['time']!.split(' ').first);
        final bTime = int.parse(b['time']!.split(' ').first);
        return aTime.compareTo(bTime);
      });
    }

    return result;
  }

  void openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MyProfileScreen(),
      ),
    );
  }

  void openBlogDetails(Map<String, String> post) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const BlogDetailsScreen(),
      ),
    );
  }

  void toggleBookmark(String title) {
    setState(() {
      if (bookmarkedPosts.contains(title)) {
        bookmarkedPosts.remove(title);
      } else {
        bookmarkedPosts.add(title);
      }
    });
  }

  void selectTopic(String topic) {
    setState(() {
      selectedTopic = topic;
      topicFilterApplied = true;
    });
  }

  Future<void> showSortOptions() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: const Color(0xFF171717),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        final options = [
          'Default',
          'Title A-Z',
          'Title Z-A',
          'Reading Time',
        ];

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sort Posts By',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                ...options.map((option) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      option,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    trailing: sortBy == option
                        ? const Icon(
                            Icons.check,
                            color: Color(0xFFFFD600),
                          )
                        : null,
                    onTap: () {
                      Navigator.pop(context, option);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );

    if (selected != null) {
      setState(() {
        sortBy = selected;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final visiblePosts = displayedPosts;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // Top Profile and Notification
              Row(
                children: [
                  GestureDetector(
                    onTap: openProfile,
                    child: CircleAvatar(
                      radius: 19,
                      backgroundImage: AssetImage(AppImages.avatar1),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('No new notifications'),
                            backgroundColor: Color(0xFF252525),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Heading
              const Text(
                'Explore',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 17),

              // Topic Selection
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: topics.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 9),
                  itemBuilder: (context, index) {
                    final topic = topics[index];
                    final isSelected = selectedTopic == topic;

                    return GestureDetector(
                      onTap: () => selectTopic(topic),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFFFD600)
                              : const Color(0xFF202020),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          topic,
                          style: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 22),

              // Following and Sorting
              Row(
                children: [
                  const Text(
                    'FOLLOWING',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: showSortOptions,
                    child: Row(
                      children: [
                        const Text(
                          'Sort By',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                          size: 17,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Blog Posts
              Expanded(
                child: visiblePosts.isEmpty
                    ? const Center(
                        child: Text(
                          'No posts found for this topic.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: visiblePosts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 22),
                        itemBuilder: (context, index) {
                          final post = visiblePosts[index];
                          final isBookmarked =
                              bookmarkedPosts.contains(post['title']);

                          return BlogPostItem(
                            post: post,
                            isBookmarked: isBookmarked,
                            onBookmark: () => toggleBookmark(post['title']!),
                            onAuthorTap: openProfile,
                            onPostTap: () => openBlogDetails(post),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Blog Post Widget
class BlogPostItem extends StatelessWidget {
  final Map<String, String> post;
  final bool isBookmarked;
  final VoidCallback onBookmark;
  final VoidCallback onAuthorTap;
  final VoidCallback onPostTap;

  const BlogPostItem({
    super.key,
    required this.post,
    required this.isBookmarked,
    required this.onBookmark,
    required this.onAuthorTap,
    required this.onPostTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Author Information
        GestureDetector(
          onTap: onAuthorTap,
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundImage: AssetImage(post['avatar']!),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post['author']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Topic: ${post['topic']}',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                post['date']!,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 8,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 13),

        // Blog Content - Tap to open details
        GestureDetector(
          onTap: onPostTap,
          behavior: HitTestBehavior.opaque,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Blog Title
              Text(
                post['title']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.3,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Blog Subtitle
              Text(
                post['subtitle']!,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 10),

              // Blog Description and Thumbnail
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      post['description']!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    child: Image.asset(
                      post['image']!,
                      width: 75,
                      height: 65,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Reading Time and Bookmark
        Row(
          children: [
            Text(
              'Read Time: ${post['time']}',
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onBookmark,
              child: Icon(
                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: isBookmarked ? const Color(0xFFFFD600) : Colors.white70,
                size: 19,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        const Divider(
          color: Colors.white12,
          height: 1,
        ),
      ],
    );
  }
}
