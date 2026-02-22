import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/device_providers.dart';
import '../../providers/protonest_providers.dart';
import '../../widgets/status_card.dart';
import 'package:timeago/timeago.dart' as timeago;

class OverviewTab extends ConsumerWidget {
  const OverviewTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDeviceId = ref.watch(selectedDeviceIdProvider);

    if (selectedDeviceId == null) {
      return const Center(child: Text('Please select a device'));
    }

    final deviceStateAsync = ref.watch(deviceStateProvider(selectedDeviceId));

    return RefreshIndicator(
      onRefresh: () => ref.refresh(deviceStateProvider(selectedDeviceId).future),
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Header Status
          _buildConnectionStatus(context, deviceStateAsync.hasValue),
          const SizedBox(height: 16),

          // Grid of Cards
          deviceStateAsync.when(
            data: (state) {
              if (state == null) {
                return const Center(child: Text('No data available'));
              }
              return GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  StatusCard(
                    title: 'Battery',
                    icon: Icons.battery_full,
                    value: '85%', // Placeholder or future impl
                    subtitle: 'Charging',
                  ),
                  StatusCard(
                    title: 'WiFi Signal',
                    icon: Icons.wifi,
                    value: state.wifiRssi?.value != null 
                        ? '${state.wifiRssi!.value} dBm' 
                        : '--',
                    subtitle: _rssiDescription(state.wifiRssi?.value as int?),
                  ),
                  StatusCard(
                    title: 'Firmware',
                    icon: Icons.system_update,
                    value: state.fwVersion?.value?.toString() ?? '--',
                    subtitle: 'Up to date',
                  ),
                  StatusCard(
                    title: 'Volume',
                    icon: Icons.volume_up,
                    value: '${state.volume?.value ?? 0}%',
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
          ),

          const SizedBox(height: 16),
          
          // Last Vision Reply Preview
          Text(
            'Last Vision Reply',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          deviceStateAsync.when(
            data: (state) {
              final reply = state?.lastReply?.value;
              if (reply == null) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No recent replies'),
                  ),
                );
              }
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(
                            label: Text(reply.mode ?? 'Unknown'),
                            visualDensity: VisualDensity.compact,
                          ),
                          if (reply.timestamp != null)
                             Text(
                              timeago.format(DateTime.fromMillisecondsSinceEpoch(reply.timestamp!)),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        reply.text ?? 'No text content',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (reply.latencyMs != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            'Latency: ${reply.latencyMs}ms',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectionStatus(BuildContext context, bool isConnected) {
     final theme = Theme.of(context);
     
     return Container(
       padding: const EdgeInsets.all(12),
       decoration: BoxDecoration(
         color: isConnected ? Colors.green.withOpacity(0.1) : theme.colorScheme.errorContainer.withOpacity(0.2),
         borderRadius: BorderRadius.circular(12),
         border: Border.all(
           color: isConnected ? Colors.green : theme.colorScheme.error,
         ),
       ),
       child: Row(
         children: [
           Icon(
             isConnected ? Icons.cloud_done : Icons.cloud_off,
             color: isConnected ? Colors.green : theme.colorScheme.error,
           ),
           const SizedBox(width: 12),
           Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(
                 isConnected ? 'Protonest Live' : 'Connecting to Stream...',
                 style: theme.textTheme.titleSmall?.copyWith(
                   fontWeight: FontWeight.bold,
                 ),
               ),
               Text(
                 isConnected ? 'Receiving real-time updates' : 'Using cached data',
                 style: theme.textTheme.bodySmall,
               ),
             ],
           ),
         ],
       ),
     );
  }

  String? _rssiDescription(int? rssi) {
    if (rssi == null) return null;
    if (rssi > -50) return 'Excellent';
    if (rssi > -60) return 'Good';
    if (rssi > -70) return 'Fair';
    return 'Weak';
  }
}
