import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';

part 'notice_board.g.dart';

@Riverpod(keepAlive: true)
class NoticeBoard extends _$NoticeBoard {
  final _pending = <String>{};

  NoticeRepository get _repo => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() => _repo.fetch();

  /// Each method returns false only when it fails.
  Future<bool> refresh() async {
    try {
      final items = await _repo.fetch();
      state = AsyncData([
        for (final n in items)
          _pending.contains(n.id) ? n.copyWith(isRead: true) : n,
      ]);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> markRead(String id) {
    return _optimistic({id}, () => _repo.markRead(id));
  }

  Future<bool> markAllRead() async {
    if (_pending.isNotEmpty) return true; // wait for saves in flight
    final ids = {
      for (final n in state.value ?? <Notice>[])
        if (!n.isRead) n.id,
    };
    return _optimistic(ids, _repo.markAllRead);
  }

  Future<bool> _optimistic(
    Set<String> ids,
    Future<void> Function() save,
  ) async {
    final targets = {
      for (final n in state.value ?? <Notice>[])
        if (ids.contains(n.id) && !n.isRead) n.id,
    };
    if (targets.isEmpty) return true; // also blocks double taps
    _pending.addAll(targets);
    _set(targets, true);
    try {
      await save();
      return true;
    } catch (_) {
      _set(targets, false);
      return false;
    } finally {
      _pending.removeAll(targets);
    }
  }

  void _set(Set<String> ids, bool read) {
    state = AsyncData([
      for (final n in state.value ?? <Notice>[])
        ids.contains(n.id) ? n.copyWith(isRead: read) : n,
    ]);
  }
}
