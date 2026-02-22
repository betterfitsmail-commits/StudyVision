// lib/services/provisioning_service.dart

import 'dart:async';
import 'package:esp_provisioning_wifi/esp_provisioning_service.dart';
import '../core/app_logger.dart';

class WifiNetwork {
  final String ssid;
  
  // The package returns only strings (SSID), so we might lose RSSI/Security info 
  // unless we parse the raw data if the package offered it. 
  // Looking at the package API: check scanWifiNetworks return type.
  // It returns Future<List<String>>. So we only get SSIDs.
  
  WifiNetwork(this.ssid);

  @override
  String toString() => ssid;
}

class ProvisioningService {
  ProvisioningService._();
  static final ProvisioningService instance = ProvisioningService._();

  final _log = AppLogger.instance;
  final _prov = EspProvisioningService();

  // ── Scanning ──────────────────────────────────────────────────────────────

  Future<List<String>> scanForDevices({String prefix = 'SmartGlass_'}) async {
    _log.info('Starting BLE scan for prefix: $prefix');
    try {
      final devices = await _prov.scanBleDevices(prefix);
      _log.info('Found ${devices.length} devices: $devices');
      return devices;
    } catch (e) {
      _log.error('Scan failed: $e');
      rethrow;
    }
  }

  // ── Connection & WiFi Scan ────────────────────────────────────────────────

  /// Connects to [deviceName] using [pop] (Proof of Possession) and scans for WiFi networks.
  /// Returns a list of SSIDs.
  Future<List<String>> scanWifiNetworks(String deviceName, String pop) async {
    _log.info('Connecting to $deviceName (PoP: $pop) and scanning WiFi...');
    try {
      final networks = await _prov.scanWifiNetworks(deviceName, pop);
      _log.info('Found ${networks.length} WiFi networks');
      return networks;
    } catch (e) {
      _log.error('WiFi Scan failed: $e');
      rethrow;
    }
  }

  // ── Provisioning ──────────────────────────────────────────────────────────

  Future<bool> provisionDevice(String deviceName, String pop, String ssid, String password) async {
    _log.info('Provisioning $deviceName with SSID: $ssid...');
    try {
      final success = await _prov.provisionWifi(deviceName, pop, ssid, password);
      _log.info('Provisioning result: $success');
      return success ?? false;
    } catch (e) {
      _log.error('Provisioning failed: $e');
      rethrow;
    }
  }
}
