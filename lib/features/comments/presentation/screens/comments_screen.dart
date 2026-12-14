import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import 'type_comment_screen.dart';
import 'reply_comment_screen.dart';
import '../../../settings/presentation/screens/comment_actions_screen.dart';

class CommentsScreen extends StatefulWidget {
  const CommentsScreen({super.key});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final List<Map<String, String>> comments = [
    {
      'name': 'Adam Shafi',
      'avatar': 'lib/assets/images/avatar2.jpg',
      'time': '20 min ago',
      'text':
          'This is very useful blog post, I love this! Thank You @mansur for this kind of post 😊',
      'likes': '126',
      'replies': '10 Reply',
    },
    {
      'name': 'Sami Ahmed',
      'avatar': 'lib/assets/images/avatar3.jpg',
      'time': '1 day ago',
      'text':
          'I already read about UX and its makes me improve my design work. Now I can research more about UX the UI. Also this post really very helpful to me. I just learn something new about UX 😊👏',
      'likes': '10',
      'replies': '10 Reply',
    },
    {
      'name': 'Mahdi Ahmed',
      'avatar': 'lib/assets/images/avatar4.jpg',
      'time': '1 day ago',
      'text':
          'I already read about UX and its makes me improve my design work. This post really improve my design work.',
      'likes': '8',
      'replies': '2 Reply',
    },
  ];

  void _openActions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentActionsScreen(
        onReport: () {
          Navigator.pop(context);
          _showMessage('Comment reported');
        },
        onBlock: () {
          Navigator.pop(context);
          _showMessage('User blocked');
        },
        onDismiss: () => Navigator.pop(context),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _openReply(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReplyCommentScreen(commenterName: name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.chevron_left,
            color: Colors.white,
          ),
        ),
        title: const Text(
          'Comments',
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 15, 16, 10),
              itemCount: comments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 25),
              itemBuilder: (context, index) {
                final comment = comments[index];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: const Color(0xFF555555),
                          backgroundImage: AssetImage(
                            comment['avatar']!,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Text(
                          comment['name']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Text(
                          comment['time']!,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 9,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _openActions,
                          icon: const Icon(
                            Icons.more_horiz,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 39),
                      child: Text(
                        comment['text']!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          height: 1.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 13),
                    Padding(
                      padding: const EdgeInsets.only(left: 39),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.favorite_border,
                            color: Colors.white70,
                            size: 16,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            comment['likes']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(width: 20),
                          const Icon(
                            Icons.chat_bubble_outline,
                            color: Colors.white70,
                            size: 15,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            comment['replies']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => _openReply(comment['name']!),
                            child: const Text(
                              'Reply',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TypeCommentScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Color(0xFF292929)),
                  ),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Write your comment',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.send,
                      color: AppColors.primary,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
