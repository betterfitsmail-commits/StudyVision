// lib/screens/devices/device_list_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../providers/device_providers.dart';

class DeviceListPage extends ConsumerStatefulWidget {
  const DeviceListPage({super.key});

  @override
  ConsumerState<DeviceListPage> createState() => _DeviceListPageState();
}

class _DeviceListPageState extends ConsumerState<DeviceListPage> {
  void _showAddDialog() {
    final idCtrl = TextEditingController();
    final nickCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        final cardColor = isDark ? AppTheme.darkCard : AppTheme.surfaceCard;
        final textColor =
            isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;

        return AlertDialog(
          backgroundColor: cardColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Add Device',
              style: GoogleFonts.spaceGrotesk(
                  fontWeight: FontWeight.bold, color: textColor)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: idCtrl,
                style: GoogleFonts.spaceGrotesk(color: textColor),
                decoration: InputDecoration(
                  labelText: 'Device ID',
                  labelStyle: GoogleFonts.spaceGrotesk(),
                  hintText: AppConstants.defaultDeviceId,
                  hintStyle: GoogleFonts.spaceGrotesk(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nickCtrl,
                style: GoogleFonts.spaceGrotesk(color: textColor),
                decoration: InputDecoration(
                  labelText: 'Nickname (optional)',
                  labelStyle: GoogleFonts.spaceGrotesk(),
                  hintText: 'My Smart Glasses',
                  hintStyle: GoogleFonts.spaceGrotesk(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: GoogleFonts.spaceGrotesk(color: AppTheme.accentBlue)),
            ),
            FilledButton(
              onPressed: () async {
                final id = idCtrl.text.trim();
                if (id.isEmpty) return;
                final nick = nickCtrl.text.trim().isEmpty
                    ? id
                    : nickCtrl.text.trim();
                final repo = ref.read(deviceRepositoryProvider);
                if (repo == null) {
                  debugPrint('ERROR: deviceRepositoryProvider is null — user not authenticated?');
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Error: Not authenticated. Please sign in again.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                  return;
                }
                try {
                  debugPrint('Adding device: $id ($nick) for uid: ${repo.uid}');
                  await repo.addDevice(deviceId: id, nickname: nick);
                  debugPrint('Device added successfully!');
                  ref.read(selectedDeviceIdProvider.notifier).select(id);
                  if (ctx.mounted) Navigator.pop(ctx);
                } catch (e, stack) {
                  debugPrint('ERROR adding device: $e\n$stack');
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Failed to add device: $e'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.accentBlue,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Add',
                  style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final devicesAsync = ref.watch(devicesStreamProvider);
    final selectedId = ref.watch(selectedDeviceIdProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary;
    final subColor =
        isDark ? AppTheme.darkTextSecondary : AppTheme.textSecondary;
    final cardColor = isDark ? AppTheme.darkCard : AppTheme.surfaceCard;
    final borderColor = isDark ? AppTheme.darkBorder : AppTheme.borderSubtle;

    return Scaffold(
      appBar: AppBar(
        title: Text('My Devices',
            style: GoogleFonts.spaceGrotesk(
                fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        backgroundColor: AppTheme.accentBlue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: Text('Add Device',
            style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600)),
      ),
      body: devicesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Error: $e',
              style: GoogleFonts.spaceGrotesk(color: Colors.red)),
        ),
        data: (devices) {
          if (devices.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.accentBlue.withValues(alpha: 0.12),
                    ),
                    child: const Icon(Icons.devices_other_rounded,
                        size: 48, color: AppTheme.accentBlue),
                  ),
                  const SizedBox(height: 16),
                  Text('No devices yet',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor)),
                  const SizedBox(height: 6),
                  Text('Tap + to add your first device',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize: 14, color: subColor)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: devices.length,
            itemBuilder: (context, i) {
              final dev = devices[i];
              final isSelected = dev.deviceId == selectedId;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      ref
                          .read(selectedDeviceIdProvider.notifier)
                          .select(dev.deviceId);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              Text('Selected: ${dev.nickname}'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.accentBlue
                              : borderColor,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.accentBlue
                                      .withValues(alpha: 0.15)
                                  : (isDark
                                      ? AppTheme.darkElevated
                                      : AppTheme.surfaceElevated),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.visibility_rounded,
                              color: isSelected
                                  ? AppTheme.accentBlue
                                  : subColor,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dev.nickname,
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                ),
                                Text(
                                  dev.deviceId,
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 13,
                                    color: subColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(Icons.check_circle_rounded,
                                color: AppTheme.accentBlue, size: 24),
                          const SizedBox(width: 4),
                          IconButton(
                            icon: Icon(Icons.delete_outline_rounded,
                                color: subColor, size: 22),
                            onPressed: () async {
                              final repo =
                                  ref.read(deviceRepositoryProvider);
                              if (repo != null) {
                                await repo.removeDevice(dev.deviceId);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
