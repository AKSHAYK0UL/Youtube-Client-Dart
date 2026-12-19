import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'player_source.dart';

String? _cachedVisitorData;
int _cachedVisitorDataExpiry = 0;

Future<void> clearVisitorDataCache() async {
  _cachedVisitorData = null;
  _cachedVisitorDataExpiry = 0;
  try {
    final tempDir =
        Directory("${(await getTemporaryDirectory()).path}/streamTemp");
    final file = File("${tempDir.path}/visitordata.json");
    if (await file.exists()) {
      await file.delete();
    }
  } catch (_) {}
}

Future<String?> getVisitorData({bool generateNew = false}) async {
  final now = DateTime.now().millisecondsSinceEpoch;
  if (!generateNew && _cachedVisitorData != null && now < _cachedVisitorDataExpiry) {
    return _cachedVisitorData;
  }

  final tempDir =
      Directory("${(await getTemporaryDirectory()).path}/streamTemp");
  if (!tempDir.existsSync()) {
    tempDir.createSync(recursive: true);
  }

  final file = File("${tempDir.path}/visitordata.json");
  if (await file.exists() && !generateNew) {
    dynamic data;
    try {
      data = jsonDecode(await file.readAsString());
    } catch (e) {}
    if (data == null ||
        now > (data![1] + 6 * 3600000)) {
      generateNew = true;
    } else {
      _cachedVisitorData = data[0];
      _cachedVisitorDataExpiry = data[1] + 6 * 3600000;
      return _cachedVisitorData;
    }
  }

  final visitorData_ = await getVisitorDataCommon();
  if (visitorData_ != null) {
    _cachedVisitorData = visitorData_;
    _cachedVisitorDataExpiry = now + 6 * 3600000;
    await file.writeAsString(
        jsonEncode([visitorData_, now]),
        flush: true);
  }

  return visitorData_;
}
