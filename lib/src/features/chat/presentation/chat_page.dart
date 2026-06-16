import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 聊天详情页 — 1:1 复刻 Stitch「聊天详情 - 小红书风格」。
class ChatPage extends StatefulWidget {
  const ChatPage({super.key, this.name = 'Alex Johnson'});

  final String name;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _ctrl = TextEditingController();
  bool _isTyping = true;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AdaptiveScaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AdaptiveAppBar(
        backgroundColor: AppColors.surface,
        border: const Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
        leading: const AdaptiveIconButton(
          icon: AdaptiveIcon(Icons.arrow_back),
          onPressed: _noop,
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.surfaceVariant,
              backgroundImage: const NetworkImage(
                'https://i.pravatar.cc/100?img=12',
              ),
            ),
            const SizedBox(width: 12),
            Text(
              widget.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _DateDivider(text: t.yesterday),
                _Bubble(
                  text: 'Hey! Did you see the new design updates?',
                  time: '14:20',
                  mine: false,
                ),
                _Bubble(
                  text: 'Just checking them out now. They look great!',
                  time: '14:22',
                  mine: true,
                  read: true,
                ),
                const SizedBox(height: 8),
                _DateDivider(text: t.today),
                _Bubble(
                  text:
                      'I really like the new color palette. Very professional.',
                  time: '09:45',
                  mine: false,
                ),
                const SizedBox(height: 8),
                _AttachmentCard(
                  imageUrl:
                      'https://images.unsplash.com/photo-1559028012-481c04fa702d?w=600',
                  title: 'Update 1.2',
                  subtitle: 'Design System V2.0',
                  description: 'Shared the latest Figma components library.',
                ),
                if (_isTyping) ...[
                  const SizedBox(height: 8),
                  _TypingIndicator(name: widget.name.split(' ').first),
                ],
                const SizedBox(height: 80),
              ],
            ),
          ),
          _InputBar(controller: _ctrl, hint: t.typeMessage),
        ],
      ),
    );
  }

  static void _noop() {}
}

class _DateDivider extends StatelessWidget {
  const _DateDivider({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(fontSize: 12, color: Color(0xFF8E8E93)),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.text,
    required this.time,
    required this.mine,
    this.read = false,
  });

  final String text;
  final String time;
  final bool mine;
  final bool read;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: mine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.72,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: mine ? AppColors.accentBlueChat : AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(mine ? 16 : 4),
                  bottomRight: Radius.circular(mine ? 4 : 16),
                ),
                boxShadow: mine
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  color: mine ? Colors.white : AppColors.textPrimary,
                  height: 1.35,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                time,
                style: const TextStyle(fontSize: 11, color: Color(0xFF8E8E93)),
              ),
              if (read) ...[
                const SizedBox(width: 4),
                AdaptiveIcon(
                  Icons.done_all,
                  size: 14,
                  color: mine
                      ? AppColors.accentBlueChat
                      : const Color(0xFF8E8E93),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _AttachmentCard extends StatelessWidget {
  const _AttachmentCard({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  final String imageUrl;
  final String title;
  final String subtitle;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 0, top: 4, bottom: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: AppColors.surfaceVariant,
                  child: const Center(
                    child: AdaptiveIcon(
                      Icons.image_outlined,
                      color: AppColors.textHint,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8E8E93),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6E6E78),
                  ),
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Spacer(),
                    AdaptiveIcon(
                      Icons.add_circle_outline,
                      size: 22,
                      color: AppColors.accentBlueChat,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          '$name is typing...',
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF8E8E93),
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({required this.controller, required this.hint});
  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider, width: 0.5)),
      ),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      child: Row(
        children: [
          const AdaptiveIconButton(
            icon: AdaptiveIcon(
              Icons.add_circle_outline,
              color: AppColors.accentBlueChat,
            ),
            onPressed: _noop,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(20),
              ),
              child: AdaptiveTextField(
                controller: controller,
                placeholder: hint,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textPrimary,
                ),
                placeholderStyle: const TextStyle(
                  color: AppColors.textHint,
                  fontSize: 15,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isCollapsed: true,
                  contentPadding: EdgeInsets.zero,
                  filled: false,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          const AdaptiveIcon(Icons.mic_none, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.accentBlueChat,
              shape: BoxShape.circle,
            ),
            child: const AdaptiveIcon(
              Icons.send,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  static void _noop() {}
}
