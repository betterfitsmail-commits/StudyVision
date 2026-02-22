// test/api_test.dart
//
// Standalone script to test Cloud Functions API endpoints.
// Usage: dart run test/api_test.dart <FIREBASE_ID_TOKEN> <DEVICE_ID>

import 'dart:convert';
import 'dart:io';

const baseUrl =
    'https://us-central1-smartglasses-d007a.cloudfunctions.net/api';

final client = HttpClient();

Future<Map<String, dynamic>> request(
  String method,
  String path, {
  String? token,
  Map<String, dynamic>? body,
  Map<String, String>? queryParams,
}) async {
  var uri = Uri.parse('$baseUrl$path');
  if (queryParams != null) {
    uri = uri.replace(queryParameters: queryParams);
  }

  final req = await (method == 'POST'
      ? client.postUrl(uri)
      : client.getUrl(uri));

  if (token != null) {
    req.headers.set('Authorization', 'Bearer $token');
  }
  if (body != null) {
    req.headers.contentType = ContentType.json;
    req.write(jsonEncode(body));
  }

  final res = await req.close();
  final resBody = await res.transform(utf8.decoder).join();

  print('  Status: ${res.statusCode}');
  try {
    final json = jsonDecode(resBody) as Map<String, dynamic>;
    print('  Body:   ${const JsonEncoder.withIndent("  ").convert(json)}');
    return json;
  } catch (_) {
    print('  Body:   $resBody');
    return {};
  }
}

Future<void> main(List<String> args) async {
  if (args.length < 2) {
    print('Usage: dart run test/api_test.dart <FIREBASE_ID_TOKEN> <DEVICE_ID>');
    exit(1);
  }

  final token = args[0];
  final deviceId = args[1];

  print('========================================');
  print(' StudyVision Cloud Functions API Test');
  print('========================================\n');

  // 1. Health check (no auth needed)
  print('1. GET /health');
  await request('GET', '/health');
  print('');

  // 2. Get full device state (POST with body)
  print('2. POST /protonest/stateDevice');
  await request('POST', '/protonest/stateDevice',
      token: token, body: {'deviceId': deviceId});
  print('');

  // 3. Get volume topic (POST with body)
  print('3. POST /protonest/stateTopic (volume)');
  await request('POST', '/protonest/stateTopic',
      token: token, body: {'deviceId': deviceId, 'topic': 'volume'});
  print('');

  // 4. Get response_style topic (POST with body)
  print('4. POST /protonest/stateTopic (response_style)');
  await request('POST', '/protonest/stateTopic',
      token: token, body: {'deviceId': deviceId, 'topic': 'response_style'});
  print('');

  // 5. Update volume (POST with body)
  print('5. POST /protonest/updateState (volume = 5)');
  await request('POST', '/protonest/updateState',
      token: token,
      body: {'deviceId': deviceId, 'topic': 'volume', 'payload': {'value': 5}});
  print('');

  // 6. Get stream data (POST with body)
  print('6. POST /protonest/streamTopic (vision_reply - dynamic 30 days)');
  final now = DateTime.now().toUtc();
  final start = now.subtract(Duration(days: 30));
  
  // Helper to format as YYYY-MM-DDTHH:mm:ssZ (removing fractional seconds)
  String formatIso(DateTime dt) {
    return dt.toIso8601String().split('.').first + 'Z';
  }
  
  await request('POST', '/protonest/streamTopic', token: token, body: {
    'deviceId': deviceId,
    'topic': 'vision_reply',
    'pagination': '0',
    'pageSize': '50',
    'startTime': formatIso(start),
    'endTime': formatIso(now),
  });
  print('');

  // 7. Get WebSocket token (GET with query param)
  print('7. GET /protonest/wsToken');
  await request('GET', '/protonest/wsToken',
      token: token, queryParams: {'deviceId': deviceId});
  print('');

  print('========================================');
  print(' All tests complete!');
  print('========================================');

  client.close();
}
