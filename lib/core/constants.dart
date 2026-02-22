// lib/core/constants.dart
// App-wide constants for StudyVision

class AppConstants {
  AppConstants._();

  // ── Cloud Functions ──────────────────────────────────────────────────
  // Replace with your deployed Cloud Functions base URL or emulator URL.
  // e.g. https://us-central1-<project-id>.cloudfunctions.net
  // For emulator: http://10.0.2.2:5001/<project-id>/us-central1
  static const String functionsBaseUrl =
      'https://us-central1-smartglasses-d007a.cloudfunctions.net/api';
  
  static const String protonestWsUrl = 'wss://api.protonestconnect.co/ws';

  // ── Default Device ───────────────────────────────────────────────────
  static const String defaultDeviceId = 'betterfitspsk';

  // ── Protonest Topics (State — retained) ──────────────────────────────
  static const String topicFwVersion = 'fw_version';
  static const String topicWifiRssi = 'wifi_rssi';
  static const String topicLastAction = 'last_action';
  static const String topicLastReply = 'last_reply';
  static const String topicVolume = 'volume';
  static const String topicResponseStyle = 'response_style';
  static const String topicCamFramesize = 'cam_framesize';
  static const String topicCamQuality = 'cam_quality';

  static const List<String> stateTopics = [
    topicFwVersion,
    topicWifiRssi,
    topicLastAction,
    topicLastReply,
    topicVolume,
    topicResponseStyle,
    topicCamFramesize,
  ];

  // ── Protonest Topics (Stream) ────────────────────────────────────────
  static const String topicVisionReply = 'vision_reply';

  // ── Response Style Options ───────────────────────────────────────────
  static const List<String> responseStyles = [
    'concise',
    'detailed',
    'conversational',
    'technical',
  ];

  // ── Camera Framesize Options ─────────────────────────────────────────
  static const List<String> camFramesizes = [
    'QQVGA',
    'QVGA',
    'CIF',
    'VGA',
    'SVGA',
    'XGA',
    'SXGA',
    'UXGA',
  ];

  // ── Pagination ───────────────────────────────────────────────────────
  static const int defaultPageSize = 50;

  // ── App Info ──────────────────────────────────────────────────────────
  static const String appVersion = '1.0.0';
  static const String appName = 'StudyVision';
}
