import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/repair_models.dart';

class CommentsSheet extends StatefulWidget {
  final String recommendationTitle;
  final List<RepairComment> initialComments;
  final ValueChanged<List<RepairComment>> onCommentsChanged;

  const CommentsSheet({
    super.key,
    required this.recommendationTitle,
    required this.initialComments,
    required this.onCommentsChanged,
  });

  @override
  State<CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<CommentsSheet> {
  final TextEditingController _inputController = TextEditingController();
  late List<RepairComment> _comments;
  String? _replyingToCommentId;
  String? _replyingToAuthor;

  @override
  void initState() {
    super.initState();
    _comments = List<RepairComment>.from(widget.initialComments);
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _updateComments(List<RepairComment> updated) {
    setState(() => _comments = updated);
    widget.onCommentsChanged(updated);
  }

  void _toggleLike(String commentId) {
    final updated = _comments.map((c) {
      if (c.id != commentId) return c;
      final nowLiked = !c.isLiked;
      return c.copyWith(
        isLiked: nowLiked,
        likes: nowLiked ? c.likes + 1 : (c.likes - 1).clamp(0, 99999),
      );
    }).toList();
    _updateComments(updated);
  }

  void _submit() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    if (_replyingToCommentId != null) {
      final reply = RepairReply(
        id: 'rep-${DateTime.now().microsecondsSinceEpoch}',
        author: 'You',
        text: text,
        createdAt: DateTime.now(),
      );
      final updated = _comments.map((c) {
        if (c.id != _replyingToCommentId) return c;
        return c.copyWith(replies: [...c.replies, reply]);
      }).toList();
      _updateComments(updated);
      setState(() {
        _replyingToCommentId = null;
        _replyingToAuthor = null;
      });
    } else {
      final comment = RepairComment(
        id: 'com-${DateTime.now().microsecondsSinceEpoch}',
        author: 'You',
        text: text,
        createdAt: DateTime.now(),
      );
      _updateComments([comment, ..._comments]);
    }
    _inputController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.65,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Comments (${_comments.length})',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.recommendationTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _comments.isEmpty
                  ? const Center(
                      child: Text(
                        'No comments yet. Be the first to share a tip!',
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    )
                  : ListView.separated(
                      itemCount: _comments.length,
                      separatorBuilder: (_, __) => const Divider(height: 20),
                      itemBuilder: (context, index) {
                        final comment = _comments[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: AppTheme.softBlue,
                                  child: Text(
                                    comment.author.substring(0, 1).toUpperCase(),
                                    style: const TextStyle(
                                      color: AppTheme.primaryBlue,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  comment.author,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              comment.text,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppTheme.textPrimary,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                InkWell(
                                  borderRadius: BorderRadius.circular(16),
                                  onTap: () => _toggleLike(comment.id),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2,
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          comment.isLiked
                                              ? Icons.thumb_up_rounded
                                              : Icons.thumb_up_outlined,
                                          size: 15,
                                          color: comment.isLiked
                                              ? AppTheme.primaryBlue
                                              : AppTheme.textSecondary,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${comment.likes}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: comment.isLiked
                                                ? AppTheme.primaryBlue
                                                : AppTheme.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                InkWell(
                                  borderRadius: BorderRadius.circular(16),
                                  onTap: () {
                                    setState(() {
                                      _replyingToCommentId = comment.id;
                                      _replyingToAuthor = comment.author;
                                    });
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2,
                                    ),
                                    child: Text(
                                      'Reply',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppTheme.primaryBlue,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (comment.replies.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.only(left: 24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: comment.replies.map((reply) {
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 6),
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppTheme.backgroundLight,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: RichText(
                                        text: TextSpan(
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: AppTheme.textPrimary,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: '${reply.author}: ',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            TextSpan(text: reply.text),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
            ),
            if (_replyingToAuthor != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Text(
                      'Replying to $_replyingToAuthor',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _replyingToCommentId = null;
                          _replyingToAuthor = null;
                        });
                      },
                      child: const Icon(Icons.close_rounded, size: 16),
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      hintText: _replyingToAuthor != null
                          ? 'Write a reply...'
                          : 'Add a comment or tip...',
                      filled: true,
                      fillColor: AppTheme.backgroundLight,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _submit,
                  icon: const Icon(Icons.send_rounded, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
