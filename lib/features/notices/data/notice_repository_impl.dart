import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'mock_api.dart';

NoticeRepository createNoticeRepository(SharedPreferences prefs) {
  final api = MockApi(prefs);
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.local'))
    ..httpClientAdapter = api;
  return _Repository(dio, api);
}

class _Repository implements NoticeRepository {
  _Repository(this._dio, this._api);

  final Dio _dio;
  final MockApi _api;

  @override
  Future<List<Notice>> fetch() async {
    final res = await _dio.get<Map<String, dynamic>>('/notices');
    return [
      for (final n in res.data!['notices'] as List)
        Notice.fromJson(n as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> markRead(String id) => _dio.post<void>('/notices/$id/read');

  @override
  Future<void> markAllRead() => _dio.post<void>('/notices/read-all');

  @override
  void failNextRequest() => _api.failNext = true;
}
