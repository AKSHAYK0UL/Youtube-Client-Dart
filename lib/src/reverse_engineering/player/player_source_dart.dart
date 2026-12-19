import 'player_source.dart';

String? _cachedVisitorData;
int _cachedVisitorDataExpiry = 0;

Future<void> clearVisitorDataCache() async {
  _cachedVisitorData = null;
  _cachedVisitorDataExpiry = 0;
}

Future<String?> getVisitorData({bool generateNew = false}) async {
  final now = DateTime.now().millisecondsSinceEpoch;
  if (!generateNew && _cachedVisitorData != null && now < _cachedVisitorDataExpiry) {
    return _cachedVisitorData;
  }
  final res = await getVisitorDataCommon();
  if (res != null) {
    _cachedVisitorData = res;
    _cachedVisitorDataExpiry = now + 6 * 3600000;
  }
  return res;
}

