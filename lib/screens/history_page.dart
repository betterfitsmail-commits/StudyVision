import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 100,
            floating: true,
            backgroundColor: AppTheme.surfaceLight,
            title: Text(
              'History',
              style: GoogleFonts.spaceGrotesk(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI generated history',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 15,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _HistoryCard(
                    time: 'Today, 2:34 PM',
                    prompt: 'What am I looking at?',
                    response:
                        'You’re looking at a 2024 MacBook Pro. The screen shows a code editor with a Flutter project open.',
                  ),
                  const SizedBox(height: 12),
                  _HistoryCard(
                    time: 'Today, 1:12 PM',
                    prompt: 'Read the sign ahead',
                    response:
                        'The sign says "Speed Limit 35" with a school zone symbol. It’s advising reduced speed during school hours.',
                  ),
                  const SizedBox(height: 12),
                  _HistoryCard(
                    time: 'Yesterday, 6:45 PM',
                    prompt: 'Describe this person',
                    response:
                        'Person appears to be in their 30s, wearing a blue jacket. They’re holding a coffee cup and looking at their phone.',
                  ),
                  const SizedBox(height: 12),
                  _HistoryCard(
                    time: 'Yesterday, 3:20 PM',
                    prompt: 'Translate what they said',
                    response:
                        'They said: "Where is the nearest subway station?" in Spanish. Translation provided to English.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final String time;
  final String prompt;
  final String response;

  const _HistoryCard({
    required this.time,
    required this.prompt,
    required this.response,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.schedule_rounded,
                size: 14,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                time,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppTheme.accentBlue.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.record_voice_over_rounded,
                  size: 16,
                  color: AppTheme.accentBlue,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  prompt,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.surfaceElevated.withOpacity(0.6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.auto_awesome_rounded,
                  size: 16,
                  color: AppTheme.accentBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    response,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
