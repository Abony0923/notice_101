import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> fetch();
  Future<void> markRead(String id);
  Future<void> markAllRead();
  void failNextRequest();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError();
