import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/device_providers.dart';
import '../../providers/protonest_providers.dart';

class ControlsTab extends ConsumerStatefulWidget {
  const ControlsTab({super.key});

  @override
  ConsumerState<ControlsTab> createState() => _ControlsTabState();
}

class _ControlsTabState extends ConsumerState<ControlsTab> {
  // Local state for optimistic UI or just input management
  double? _volume;
  bool _isRebooting = false;
  bool _isFinding = false;

  @override
  void initState() {
    super.initState();
    // Initialize volume from provider? 
    // We can't easily do it in initState because we need to read the provider.
    // We'll rely on the provider data in build(), but allow local override while dragging.
  }

  @override
  Widget build(BuildContext context) {
    final selectedDeviceId = ref.watch(selectedDeviceIdProvider);

    if (selectedDeviceId == null) {
      return const Center(child: Text('Please select a device'));
    }

    final deviceStateAsync = ref.watch(deviceStateProvider(selectedDeviceId));
    final service = ref.read(protonestServiceProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Volume Control
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Volume', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.volume_mute),
                    Expanded(
                      child: Slider(
                        value: _volume ?? (deviceStateAsync.value?.volume?.value as num?)?.toDouble() ?? 50.0,
                        min: 0,
                        max: 100,
                        divisions: 10,
                        label: (_volume ?? (deviceStateAsync.value?.volume?.value as num?)?.toDouble() ?? 50.0).round().toString(),
                        onChanged: (val) {
                          setState(() {
                            _volume = val;
                          });
                        },
                        onChangeEnd: (val) async {
                           final success = await service.updateState(selectedDeviceId, 'volume', val.round());
                           if (success) {
                             ref.invalidate(deviceStateProvider(selectedDeviceId));
                           }
                           setState(() => _volume = null); // Reset to provider value
                        },
                      ),
                    ),
                    const Icon(Icons.volume_up),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Settings Dropdowns
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildDropdown(
                  context,
                  label: 'Response Style',
                  value: deviceStateAsync.value?.responseStyle?.value,
                  items: ['short', 'detailed', 'concise', 'funny'],
                  onChanged: (val) async {
                    if (val == null) return;
                    await service.updateState(selectedDeviceId, 'response_style', val);
                    ref.invalidate(deviceStateProvider(selectedDeviceId));
                  },
                ),
                const Divider(),
                _buildDropdown(
                  context,
                  label: 'Camera Frame Size',
                  value: deviceStateAsync.value?.camFramesize?.value,
                  items: ['QVGA', 'VGA', 'SVGA', 'HD', 'FHD'],
                  onChanged: (val) async {
                     if (val == null) return;
                     await service.updateState(selectedDeviceId, 'cam_framesize', val);
                     ref.invalidate(deviceStateProvider(selectedDeviceId));
                  },
                ),
                const Divider(),
                 _buildDropdown(
                  context,
                  label: 'Camera Quality',
                  value: deviceStateAsync.value?.camQuality?.value?.toString(),
                  items: ['4', '6', '10', '12', '20', '30', '63'],
                  onChanged: (val) async {
                     if (val == null) return;
                     await service.updateState(selectedDeviceId, 'cam_quality', int.parse(val));
                     ref.invalidate(deviceStateProvider(selectedDeviceId));
                  },
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Actions
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _isRebooting ? null : () async {
                   setState(() => _isRebooting = true);
                   final success = await service.updateState(selectedDeviceId, 'reboot', true);
                   if (mounted) {
                     ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(content: Text(success ? 'Rebooting device...' : 'Reboot failed')),
                     );
                     setState(() => _isRebooting = false);
                   }
                },
                icon: _isRebooting 
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) 
                    : const Icon(Icons.restart_alt),
                label: const Text('Reboot'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.errorContainer,
                  foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _isFinding ? null : () async {
                   setState(() => _isFinding = true);
                   final success = await service.updateState(selectedDeviceId, 'find_device', true);
                    if (mounted) {
                     ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(content: Text(success ? 'Playing sound on device...' : 'Command failed')),
                     );
                     setState(() => _isFinding = false);
                   }
                },
                icon: const Icon(Icons.notifications_active),
                label: const Text('Find Device'),
                 style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDropdown(
    BuildContext context, {
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
        DropdownButton<String>(
          value: items.contains(value) ? value : null, 
          hint: Text(value ?? 'Select'),
          underline: const SizedBox(),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
