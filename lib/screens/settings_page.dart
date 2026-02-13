import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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
              'Settings',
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
                  _SettingsSection(
                    title: 'Glasses',
                    children: [
                      _SettingsTile(
                        icon: Icons.notifications_rounded,
                        title: 'Voice notifications',
                        subtitle: 'Hear alerts through glasses',
                        trailing: Switch(value: true, onChanged: (_) {}),
                      ),
                      _SettingsTile(
                        icon: Icons.volume_up_rounded,
                        title: 'Volume',
                        subtitle: 'Output level',
                        trailing: SizedBox(
                          width: 120,
                          child: Slider(
                            value: 0.7,
                            onChanged: (_) {},
                            activeColor: AppTheme.accentBlue,
                          ),
                        ),
                      ),
                      _SettingsTile(
                        icon: Icons.battery_charging_full_rounded,
                        title: 'Battery saver',
                        subtitle: 'Reduce usage when low',
                        trailing: Switch(value: false, onChanged: (_) {}),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _SettingsSection(
                    title: 'Account',
                    children: [
                      _SettingsTile(
                        icon: Icons.person_rounded,
                        title: 'Profile',
                        subtitle: 'Name, email, avatar',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.cloud_rounded,
                        title: 'Sync & backup',
                        subtitle: 'History and prompts',
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _SettingsSection(
                    title: 'App',
                    children: [
                      _SettingsTile(
                        icon: Icons.dark_mode_rounded,
                        title: 'Dark mode',
                        subtitle: 'Always on',
                        trailing: const Icon(
                          Icons.check_circle_rounded,
                          color: AppTheme.accentBlue,
                          size: 22,
                        ),
                      ),
                      _SettingsTile(
                        icon: Icons.info_outline_rounded,
                        title: 'About StudyVision',
                        subtitle: 'Version 1.0.0',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.help_outline_rounded,
                        title: 'Help & support',
                        subtitle: 'FAQs and contact',
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: Text(
                      'StudyVision · AI Smart Glasses',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderSubtle),
          ),
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    color: AppTheme.borderSubtle,
                    indent: 56,
                  ),
                children[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceElevated,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 22, color: AppTheme.accentBlue),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing!,
              ] else if (onTap != null)
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.textSecondary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
