// lib/screens/history_page.dart
//
// Vision history with time-range filter and paginated list.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../core/theme.dart';
import '../providers/history_providers.dart';
import '../models/device_state.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;
    final subColor =
        isDark ? AppTheme.darkTextSecondary : AppTheme.textSecondary;
    final cardColor = isDark ? AppTheme.darkCard : AppTheme.surfaceCard;
    final borderColor = isDark ? AppTheme.darkBorder : AppTheme.borderSubtle;

    final filter = ref.watch(historyFilterProvider);
    final repliesAsync = ref.watch(visionRepliesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('History',
            style: GoogleFonts.spaceGrotesk(
                fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      body: Column(
        children: [
          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: HistoryFilter.values.map((f) {
                final isActive = f == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(_filterLabel(f)),
                    selected: isActive,
                    selectedColor:
                        AppTheme.accentBlue.withValues(alpha: 0.15),
                    checkmarkColor: AppTheme.accentBlue,
                    labelStyle: GoogleFonts.spaceGrotesk(
                      color: isActive ? AppTheme.accentBlue : subColor,
                      fontWeight:
                          isActive ? FontWeight.w600 : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: isActive ? AppTheme.accentBlue : borderColor,
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    onSelected: (_) {
                      ref.read(historyFilterProvider.notifier).state = f;
                      ref.read(historyPageProvider.notifier).state = 0;
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // List
          Expanded(
            child: repliesAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text('Error: $e',
                    style: GoogleFonts.spaceGrotesk(color: Colors.red)),
              ),
              data: (replies) {
                if (replies.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.history_rounded,
                            size: 48, color: subColor),
                        const SizedBox(height: 12),
                        Text('No history yet',
                            style: GoogleFonts.spaceGrotesk(
                                fontSize: 16, color: subColor)),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 8),
                  itemCount: replies.length,
                  itemBuilder: (_, i) {
                    final r = replies[i];
                    return _ReplyCard(
                      reply: r,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      textColor: textColor,
                      subColor: subColor,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _filterLabel(HistoryFilter f) {
    switch (f) {
      case HistoryFilter.lastHour:
        return 'Last Hour';
      case HistoryFilter.last24h:
        return '24 Hours';
      case HistoryFilter.last7d:
        return '7 Days';
      case HistoryFilter.custom:
        return '30 Days';
    }
  }
}

class _ReplyCard extends StatelessWidget {
  final VisionReply reply;
  final Color cardColor;
  final Color borderColor;
  final Color textColor;
  final Color subColor;

  const _ReplyCard({
    required this.reply,
    required this.cardColor,
    required this.borderColor,
    required this.textColor,
    required this.subColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color:
                        AppTheme.accentBlue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    reply.mode ?? 'Vision',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.accentBlue,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  reply.timestamp != null 
                    ? timeago.format(DateTime.fromMillisecondsSinceEpoch(reply.timestamp!))
                    : '',
                  style: GoogleFonts.spaceGrotesk(
                      fontSize: 12, color: subColor),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              reply.text ?? '',
              style: GoogleFonts.spaceGrotesk(
                  fontSize: 15, color: textColor, height: 1.5),
            ),
            if (reply.latencyMs != null) ...[
              const SizedBox(height: 8),
              Text(
                '${reply.latencyMs} ms',
                style: GoogleFonts.spaceGrotesk(
                    fontSize: 11, color: subColor),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
