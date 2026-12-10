import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockApi implements HttpClientAdapter {
  MockApi(this._prefs);

  final SharedPreferences _prefs;
  bool failNext = false;
  List<Map<String, dynamic>>? _cache;

  Future<List<Map<String, dynamic>>> _load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final read = _prefs.getStringList('read_ids') ?? [];
    return _cache = [
      for (final n in jsonDecode(raw)['notices'] as List)
        {...n, if (read.contains(n['id'])) 'is_read': true},
    ];
  }

  Future<void> _save(Iterable<Map<String, dynamic>> items) async {
    final ids = {...?_prefs.getStringList('read_ids')};
    ids.addAll(items.map((n) => n['id'] as String));
    if (!await _prefs.setStringList('read_ids', ids.toList())) {
      throw Exception('storage');
    }
    for (final n in items) {
      n['is_read'] = true;
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method == 'GET';
    final fail = failNext;
    failNext = false;
    await Future<void>.delayed(Duration(milliseconds: isGet ? 5000 : 500));
    final network = await Connectivity().checkConnectivity();
    if (fail || network.contains(ConnectivityResult.none)) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'mock failure',
      );
    }

    Object body;
    if (isGet) {
      var items = <Map<String, dynamic>>[];
      items = await _load(); // EMPTY STATE: comment out this line
      final unread = options.uri.queryParameters['filter'] == 'unread';
      body = {
        'server_time': DateTime.now().toIso8601String(),
        'notices': items
            .where((n) => !unread || n['is_read'] == false)
            .toList(),
      };
    } else if (options.path.endsWith('read-all')) {
      final unread = (await _load())
          .where((n) => n['is_read'] == false)
          .toList();
      await _save(unread);
      body = {'updated': unread.length};
    } else {
      final id = options.uri.pathSegments[1];
      await _save((await _load()).where((n) => n['id'] == id).toList());
      body = {'id': id, 'is_read': true};
    }
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
