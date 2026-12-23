import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_image_path.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_texts.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../constants/chat_constants.dart';
import '../../providers/chat_details_controller_provider.dart';
import '../chat_details_message_bubble_widget.dart';
import 'chat_details_typing_indicator_view.dart';

/// The conversation, newest at the bottom. Messages are grouped by sender and by day,
/// and messages that arrive while the screen is open animate in.
class ChatDetailsMessagesView extends ConsumerStatefulWidget {
  /// Space covered by the pinned ad ticket.
  final double topInset;

  /// Space covered by the floating composer.
  final double bottomInset;

  const ChatDetailsMessagesView({
    super.key,
    this.topInset = 0,
    this.bottomInset = 0,
  });

  @override
  ConsumerState<ChatDetailsMessagesView> createState() => _ChatDetailsMessagesViewState();
}

class _ChatDetailsMessagesViewState extends ConsumerState<ChatDetailsMessagesView> {
  final ScrollController _scrollController = ScrollController();

  /// Ids present when the conversation first showed: these don't animate.
  Set<int>? _initialIds;

  /// Optimistic (negative) id -> real id, so a sent bubble keeps its widget when the server
  /// confirms it instead of being rebuilt (and re-animated) under a new key.
  final Map<int, int> _aliasOfReal = {};

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Since reverse: true, maxScrollExtent is the TOP of the conversation (oldest messages)
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - ChatConstants.fetchMoreThreshold) {
      ref.read(chatDetailsControllerProvider.notifier).fetchMoreMessages(
            onFailure: (message, type) async {},
          );
    }
  }

  void _trackReplacements(List<ChatMessage> previous, List<ChatMessage> next) {
    final nextIds = next.map((m) => m.id).toSet();
    final gone = previous.where((m) => m.id < 0 && !nextIds.contains(m.id));
    if (gone.isEmpty) return;
    final prevIds = previous.map((m) => m.id).toSet();
    final fresh = next.where((m) => m.id > 0 && !prevIds.contains(m.id)).toList();
    for (final old in gone) {
      final match = fresh.where((m) => m.content == old.content && m.senderId == old.senderId && m.type == old.type);
      if (match.isNotEmpty) {
        _aliasOfReal[match.first.id] = _aliasOfReal[old.id] ?? old.id;
        _initialIds?.add(match.first.id);
      }
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    ref.listen(
      chatDetailsControllerProvider.select((v) => v.messages),
      (previous, next) {
        _trackReplacements(previous ?? const [], next);
        if (next.length > (previous?.length ?? 0)) {
          // Follow the conversation when we're near the bottom (reverse: true, so near 0)
          if (_scrollController.hasClients && _scrollController.position.pixels < 120) {
            _scrollController.animateTo(
              0,
              duration: AppMotion.slow,
              curve: AppMotion.emphasized,
            );
          }
        }
      },
    );

    final currentUserId = ref.watch(chatDetailsControllerProvider.select((v) => v.currentUserId));
    final messages = ref.watch(chatDetailsControllerProvider.select((v) => v.messages));
    final isLoadMoreLoading = ref.watch(chatDetailsControllerProvider.select((v) => v.isLoadMoreLoading));
    final localeKey = ref.watch(localeNameProvider);

    // The first non empty list is what was already there
    if (_initialIds == null && messages.isNotEmpty) {
      _initialIds = messages.map((m) => m.id).toSet();
    }

    final entries = _buildEntries(messages, currentUserId);
    // Bottom: typing bubble. Top: intro card (+ spinner while paging).
    final itemCount = 1 + entries.length + 1 + (isLoadMoreLoading ? 1 : 0);

    // Lets the list find a bubble again after rows were inserted below it, so its state
    // (entrance, ticks) survives instead of being rebuilt at a new index
    final indexOfKey = <Key, int>{const ValueKey('typing'): 0, const ValueKey('intro'): itemCount - 1};
    for (var i = 0; i < entries.length; i++) {
      indexOfKey[_keyOf(entries[i])] = i + 1;
    }

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: EdgeInsets.only(
        top: widget.topInset + 8,
        bottom: widget.bottomInset + 6,
        left: 14,
        right: 14,
      ),
      itemCount: itemCount,
      findChildIndexCallback: (key) => indexOfKey[key],
      itemBuilder: (context, index) {
        if (index == 0) {
          return const ChatDetailsTypingIndicatorView(key: ValueKey('typing'));
        }
        final i = index - 1;
        if (i < entries.length) {
          final entry = entries[i];
          if (entry.date != null) {
            return _DateSeparator(
              key: _keyOf(entry),
              label: _dateText(context, entry.date!, localeKey),
            );
          }
          final message = entry.message!;
          final stableId = _stableId(message);
          final isMe = message.senderId == currentUserId;
          final isNew = _initialIds != null && !_initialIds!.contains(message.id) && !_initialIds!.contains(stableId);
          return ChatDetailsMessageBubbleWidget(
            key: _keyOf(entry),
            message: message,
            isMe: isMe,
            isFirstInGroup: entry.isFirstInGroup,
            isLastInGroup: entry.isLastInGroup,
            entrance: !isNew
                ? ChatBubbleEntrance.none
                : isMe
                    ? ChatBubbleEntrance.fromComposer
                    : ChatBubbleEntrance.fromPeer,
          );
        }
        if (isLoadMoreLoading && i == entries.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: AppOrbitLoader(size: 26)),
          );
        }
        return const _ConversationIntro(key: ValueKey('intro'));
      },
    );
  }

  int _stableId(ChatMessage message) => _aliasOfReal[message.id] ?? message.id;

  Key _keyOf(_Entry entry) =>
      entry.date != null ? ValueKey('date_${entry.date!.millisecondsSinceEpoch}') : ValueKey('m_${_stableId(entry.message!)}');

  /// Flattens messages (newest first) into bubbles and day pills, in list order.
  List<_Entry> _buildEntries(List<ChatMessage> messages, int currentUserId) {
    final entries = <_Entry>[];
    bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
    bool joins(ChatMessage a, ChatMessage b) =>
        a.senderId == b.senderId && sameDay(a.createdAt, b.createdAt) && a.createdAt.difference(b.createdAt).inMinutes.abs() < 5;

    for (var i = 0; i < messages.length; i++) {
      final m = messages[i];
      final newer = i > 0 ? messages[i - 1] : null;
      final older = i < messages.length - 1 ? messages[i + 1] : null;
      entries.add(
        _Entry.message(
          m,
          isFirstInGroup: older == null || !joins(m, older),
          isLastInGroup: newer == null || !joins(m, newer),
        ),
      );
      if (older == null || !sameDay(m.createdAt, older.createdAt)) {
        entries.add(_Entry.date(DateTime(m.createdAt.year, m.createdAt.month, m.createdAt.day)));
      }
    }
    return entries;
  }

  String _dateText(BuildContext context, DateTime date, String localeKey) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (date == today) return context.localization.today;
    if (date == today.subtract(const Duration(days: 1))) return context.localization.yesterday;
    if (today.difference(date).inDays < 7) return DateFormat('EEEE', localeKey).format(date);
    return DateFormat('d MMMM yyyy', localeKey).format(date);
  }
}

class _Entry {
  final ChatMessage? message;
  final DateTime? date;
  final bool isFirstInGroup;
  final bool isLastInGroup;

  const _Entry.message(this.message, {required this.isFirstInGroup, required this.isLastInGroup}) : date = null;

  const _Entry.date(this.date)
      : message = null,
        isFirstInGroup = false,
        isLastInGroup = false;
}

/// A quiet pill naming the day.
class _DateSeparator extends StatelessWidget {
  final String label;

  const _DateSeparator({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 6),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: scheme.onSurface.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.5)),
          ),
        ),
      ),
    );
  }
}

/// Top of the conversation: who you are talking to.
class _ConversationIntro extends ConsumerWidget {
  const _ConversationIntro({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.theme.colorScheme;
    final state = ref.watch(chatDetailsControllerProvider);
    final other = state.chat?.getOtherParty(state.currentUserId);
    if (other == null) return const SizedBox.shrink();
    final name = other.fullName.isNotEmpty ? other.fullName : other.username;
    final since = other.memberSince;

    return AppSettleIn(
      child: GestureDetector(
        onTap: () => context.pushNamed(
          AppRouterEnum.userDetails.name,
          pathParameters: {'userId': other.id.toString()},
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 18),
          child: Column(
            children: [
              UserInitialsAvatarWidget(
                name: name,
                pictureUri: chatImagePath(other.profilePictureUri),
                size: 68,
                withRing: true,
              ),
              const SizedBox(height: 10),
              Text(name, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: scheme.onSurface)),
              if (since != null && since.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  '${context.localization.memberSince} ${since.length >= 4 ? since.substring(0, 4) : since}',
                  style: TextStyle(fontSize: 13, color: scheme.onSurface.withValues(alpha: 0.5)),
                ),
              ],
              if (state.messages.isEmpty) ...[
                const SizedBox(height: 14),
                Text(
                  ChatTexts.of(context).sayHello,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: scheme.primary),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
