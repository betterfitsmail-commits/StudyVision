// lib/screens/settings_page.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import '../core/theme.dart';
import '../core/app_logger.dart';
import '../providers/auth_providers.dart';
import '../providers/theme_provider.dart';

import '../services/cache_service.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;
    final subColor =
        isDark ? AppTheme.darkTextSecondary : AppTheme.textSecondary;
    final cardColor = isDark ? AppTheme.darkCard : AppTheme.surfaceCard;
    final borderColor = isDark ? AppTheme.darkBorder : AppTheme.borderSubtle;

    final user = ref.watch(currentUserProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings',
            style: GoogleFonts.spaceGrotesk(
                fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // ── Account ─────────────────────────────────────────────
          _SectionTitle('Account'),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor:
                          AppTheme.accentBlue.withValues(alpha: 0.15),
                      child: Text(
                        (user?.displayName ?? user?.email ?? '?')
                            .characters
                            .first
                            .toUpperCase(),
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.accentBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.displayName ?? 'No name',
                            style: GoogleFonts.spaceGrotesk(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: textColor),
                          ),
                          Text(
                            user?.email ?? '',
                            style: GoogleFonts.spaceGrotesk(
                                fontSize: 13, color: subColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                _SettingsTile(
                  icon: Icons.logout_rounded,
                  label: 'Sign Out',
                  iconColor: Colors.red,
                  onTap: () async {
                    await ref.read(authRepositoryProvider).signOut();
                    if (context.mounted) {
                      Navigator.of(context).pushReplacementNamed('/login');
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Appearance ──────────────────────────────────────────
          _SectionTitle('Appearance'),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: Text('System',
                      style: GoogleFonts.spaceGrotesk(color: textColor)),
                  value: ThemeMode.system,
                  groupValue: themeMode,
                  activeColor: AppTheme.accentBlue,
                  onChanged: (v) =>
                      ref.read(themeModeProvider.notifier).setThemeMode(v!),
                ),
                RadioListTile<ThemeMode>(
                  title: Text('Light',
                      style: GoogleFonts.spaceGrotesk(color: textColor)),
                  value: ThemeMode.light,
                  groupValue: themeMode,
                  activeColor: AppTheme.accentBlue,
                  onChanged: (v) =>
                      ref.read(themeModeProvider.notifier).setThemeMode(v!),
                ),
                RadioListTile<ThemeMode>(
                  title: Text('Dark',
                      style: GoogleFonts.spaceGrotesk(color: textColor)),
                  value: ThemeMode.dark,
                  groupValue: themeMode,
                  activeColor: AppTheme.accentBlue,
                  onChanged: (v) =>
                      ref.read(themeModeProvider.notifier).setThemeMode(v!),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Devices ─────────────────────────────────────────────
          _SectionTitle('Devices'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: _SettingsTile(
              icon: Icons.devices_rounded,
              label: 'Manage Devices',
              onTap: () => Navigator.pushNamed(context, '/devices'),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: _SettingsTile(
              icon: Icons.wifi,
              label: 'Setup WiFi',
              onTap: () => Navigator.pushNamed(context, '/provisioning'),
            ),
          ),
          const SizedBox(height: 24),

          // ── Diagnostics ─────────────────────────────────────────
          _SectionTitle('Diagnostics'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.bug_report_outlined,
                  label: 'Export Logs',
                  onTap: () {
                    final logs = AppLogger.instance.export();
                    Share.share(logs, subject: 'StudyVision Logs');
                  },
                ),
                Divider(height: 1, indent: 16, endIndent: 16, color: borderColor),
                _SettingsTile(
                  icon: Icons.delete_sweep_outlined,
                  label: 'Clear Cache',
                  iconColor: Colors.orange,
                  onTap: () async {
                    await CacheService.instance.clearAll();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Cache cleared')),
                      );
                    }
                  },
                ),
                Divider(height: 1, indent: 16, endIndent: 16, color: borderColor),
                _SettingsTile(
                  icon: Icons.key_rounded,
                  label: 'Copy Auth Token (Debug)',
                  iconColor: Colors.purple,
                  onTap: () async {
                    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
                    if (token != null) {
                      await Clipboard.setData(ClipboardData(text: token));
                      debugPrint('TOKEN: $token');
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Token copied to clipboard & printed to console')),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── About ───────────────────────────────────────────────
          Center(
            child: Text(
              'StudyVision v1.0.0',
              style: GoogleFonts.spaceGrotesk(
                  fontSize: 13, color: subColor),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: GoogleFonts.spaceGrotesk(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: isDark ? AppTheme.darkTextSecondary : AppTheme.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.label,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;

    return ListTile(
      leading: Icon(icon,
          color: iconColor ?? AppTheme.accentBlue, size: 22),
      title: Text(label,
          style: GoogleFonts.spaceGrotesk(
              fontSize: 15, color: textColor)),
      trailing: Icon(Icons.chevron_right_rounded,
          color: isDark ? AppTheme.darkTextSecondary : AppTheme.textSecondary,
          size: 20),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }
}
