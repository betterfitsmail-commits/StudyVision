// lib/screens/home_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme.dart';
import '../providers/device_providers.dart';
import 'dashboard/overview_tab.dart';
import 'dashboard/controls_tab.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deviceId = ref.watch(selectedDeviceIdProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Refresh listener for device changes if needed
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: GoogleFonts.spaceGrotesk(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.devices),
            tooltip: 'Manage Devices',
            onPressed: () => Navigator.pushNamed(context, '/devices'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
        bottom: deviceId == null ? null : TabBar(
          controller: _tabController,
          labelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600),
          indicatorColor: theme.colorScheme.primary,
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
          tabs: const [
             Tab(text: 'Overview', icon: Icon(Icons.dashboard_outlined)),
             Tab(text: 'Controls', icon: Icon(Icons.tune_outlined)),
          ],
        ),
      ),
      body: deviceId == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.devices_other, 
                    size: 64, 
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No device selected',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/devices'),
                    icon: const Icon(Icons.add),
                    label: const Text('Select or Add Device'),
                  ),
                ],
              ),
            )
          : TabBarView(
              controller: _tabController,
              children: const [
                OverviewTab(),
                ControlsTab(),
              ],
            ),
    );
  }
}
