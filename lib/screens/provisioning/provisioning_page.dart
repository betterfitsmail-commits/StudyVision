// lib/screens/provisioning/provisioning_page.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme.dart';
import '../../services/provisioning_service.dart';

class ProvisioningPage extends StatefulWidget {
  const ProvisioningPage({super.key});

  @override
  State<ProvisioningPage> createState() => _ProvisioningPageState();
}

class _ProvisioningPageState extends State<ProvisioningPage> {
  final _service = ProvisioningService.instance;
  final _pageController = PageController();
  
  // State
  int _step = 0;
  List<String> _scanResults = [];
  bool _isScanning = false;
  bool _isConnecting = false;
  String? _selectedDevice;
  
  List<String> _wifiNetworks = [];
  bool _isLoadingWifi = false;
  String? _selectedWifi;
  
  final _popController = TextEditingController(text: 'smartglass'); // Default PoP
  final _passwordController = TextEditingController();
  bool _isProvisioning = false;
  String? _statusMessage;
  bool _isSuccess = false;

  @override
  void initState() {
    super.initState();
    _startScan();
  }

  @override
  void dispose() {
    // _service.stopScan(); // Not available in package wrapper
    _pageController.dispose();
    _popController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _startScan() async {
    setState(() => _isScanning = true);
    try {
      final results = await _service.scanForDevices();
      if (mounted) {
        setState(() {
          _scanResults = results;
          _isScanning = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isScanning = false);
        _showError(e.toString());
      }
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _nextStep() {
    setState(() => _step++);
    _pageController.nextPage(
        duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  // ── Step 1: Connect ────────────────────────────────────────────────────────

  Future<void> _connectToDevice(String deviceName) async {
    if (_isConnecting) return;
    
    // Show PoP Dialog first
    final pop = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Enter PoP for $deviceName'),
        content: TextField(
          controller: _popController,
          decoration: const InputDecoration(labelText: 'Proof of Possession', hintText: 'smartglass'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, _popController.text), child: const Text('Connect')),
        ],
      ),
    );

    if (pop == null) return;

    setState(() {
      _isConnecting = true;
      _selectedDevice = deviceName;
      _isLoadingWifi = true; // Show loading on next screen
    });
    
    _nextStep(); // Go to WiFi scan page (loading state)

    try {
      final networks = await _service.scanWifiNetworks(deviceName, pop);
      if (mounted) {
        setState(() {
          _wifiNetworks = networks;
          _isLoadingWifi = false;
          _isConnecting = false;
        });
      }
    } catch (e) {
      if (mounted) {
        _showError('Connection/Scan failed: $e');
        setState(() => _isConnecting = false);
        Navigator.pop(context); // Go back
      }
    }
  }

  // ── Step 2: Provision ──────────────────────────────────────────────────────

  Future<void> _submitProvisioning() async {
    if (_selectedWifi == null) return;
    final pass = _passwordController.text;
    final pop = _popController.text;

    setState(() {
      _isProvisioning = true;
      _statusMessage = 'Sending credentials...';
    });
    _nextStep(); // Go to status page

    try {
      final success = await _service.provisionDevice(_selectedDevice!, pop, _selectedWifi!, pass);
      if (mounted) {
        setState(() {
          _isProvisioning = false;
          _isSuccess = success;
          _statusMessage = success 
              ? 'Success! Device is connecting to WiFi.' 
              : 'Provisioning failed (Device returned failure).';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isProvisioning = false;
          _isSuccess = false;
          _statusMessage = 'Failed to provision: $e';
        });
      }
    }
  }

  // ── UI Builder ─────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Setup WiFi', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold)),
        actions: [
          if (_step == 0)
            IconButton(icon: const Icon(Icons.refresh), onPressed: _startScan)
        ],
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildScanStep(),
          _buildWifiSelectStep(),
          _buildStatusStep(),
        ],
      ),
    );
  }

  Widget _buildScanStep() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Scanning for Smart Glasses...',
            style: GoogleFonts.spaceGrotesk(fontSize: 16),
          ),
        ),
        if (_isScanning) const LinearProgressIndicator(),
        Expanded(
          child: _scanResults.isEmpty
              ? Center(child: Text('No devices found', style: GoogleFonts.spaceGrotesk(color: Colors.grey)))
              : ListView.builder(
                  itemCount: _scanResults.length,
                  itemBuilder: (_, i) {
                    final name = _scanResults[i];
                    return ListTile(
                      leading: const Icon(Icons.bluetooth, color: AppTheme.accentBlue),
                      title: Text(name),
                      trailing: ElevatedButton(
                        onPressed: _isConnecting ? null : () => _connectToDevice(name),
                        child: _isConnecting && _selectedDevice == name
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2))
                            : const Text('Connect'),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildWifiSelectStep() {
    if (_isLoadingWifi) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text('Connecting & Scanning WiFi...', style: GoogleFonts.spaceGrotesk()),
          ],
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Select WiFi Network',
            style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _wifiNetworks.length,
            itemBuilder: (_, i) {
              final ssid = _wifiNetworks[i];
              return ListTile(
                leading: const Icon(Icons.wifi, color: Colors.black87),
                title: Text(ssid),
                onTap: () => _showPasswordDialog(ssid),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showPasswordDialog(String ssid) {
    _selectedWifi = ssid;
    _passwordController.clear();
    
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Enter Password for $ssid'),
        content: TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Password'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _submitProvisioning();
            },
            child: const Text('Connect'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusStep() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _isSuccess ? Icons.check_circle : (_isProvisioning ? Icons.sync : Icons.error),
              size: 64,
              color: _isSuccess ? Colors.green : (_isProvisioning ? Colors.blue : Colors.red),
            ),
            const SizedBox(height: 16),
            Text(
              _statusMessage ?? '',
              textAlign: TextAlign.center,
              style: GoogleFonts.spaceGrotesk(fontSize: 18),
            ),
            const SizedBox(height: 32),
            if (!_isProvisioning)
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
          ],
        ),
      ),
    );
  }
}
