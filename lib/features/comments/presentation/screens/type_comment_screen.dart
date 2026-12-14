import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class TypeCommentScreen extends StatefulWidget {
  const TypeCommentScreen({super.key});

  @override
  State<TypeCommentScreen> createState() => _TypeCommentScreenState();
}

class _TypeCommentScreenState extends State<TypeCommentScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendComment() {
    if (_controller.text.trim().isEmpty) return;

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Comment added in this demo')),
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
            Icons.close,
            color: Colors.white,
          ),
        ),
        title: const Text(
          'Write Comment',
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        actions: [
          IconButton(
            onPressed: _sendComment,
            icon: const Icon(
              Icons.send,
              color: AppColors.primary,
              size: 20,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor: Color(0xFF555555),
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 17,
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  'Adam Shafi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Expanded(
              child: TextField(
                controller: _controller,
                autofocus: true,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.5,
                ),
                decoration: const InputDecoration(
                  hintText: 'Write your comment...',
                  hintStyle: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
