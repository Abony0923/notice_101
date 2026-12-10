import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme.dart';
import '../domain/notice_repository.dart';
import 'notice_board.dart';
import 'widgets.dart';

enum Filter { all, unread, exams, classes }

class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  Filter _filter = Filter.all;
  String? _openId;

  NoticeBoard get _board => ref.read(noticeBoardProvider.notifier);

  Future<void> _run(Future<bool> Function() action, String errorKey) async {
    if (await action() || !mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(context.tr(errorKey)),
          action: SnackBarAction(
            label: context.tr('retry'),
            onPressed: () => _run(action, errorKey),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final notices = ref.watch(noticeBoardProvider);
    final unread = notices.value?.where((n) => !n.isRead).length ?? 0;
    final bangla = context.locale.languageCode == 'bn';

    return Scaffold(
      appBar: AppBar(
        title: Badge(
          isLabelVisible: unread > 0,
          label: Text(
            NumberFormat.decimalPattern(bangla ? 'bn' : 'en').format(unread),
          ),
          offset: const Offset(Gap.l, -Gap.s),
          child: Text(context.tr('title')),
        ),
        actions: [
          if (kDebugMode)
            IconButton(
              icon: const Icon(Icons.bug_report_outlined),
              tooltip: context.tr('fail_next'),
              onPressed: () {
                ref.read(noticeRepositoryProvider).failNextRequest();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(context.tr('fail_next'))),
                );
              },
            ),
          IconButton(
            icon: const Icon(Icons.translate),
            tooltip: context.tr('language'),
            onPressed: () => context.setLocale(Locale(bangla ? 'en' : 'bn')),
          ),
          TextButton(
            onPressed: unread == 0
                ? null
                : () => _run(_board.markAllRead, 'mark_failed'),
            child: Text(context.tr('mark_all')),
          ),
        ],
      ),
      body: notices.when(
        skipLoadingOnRefresh: false,
        loading: () => const Skeleton(),
        error: (_, _) => Message(
          icon: Icons.warning_amber_rounded,
          title: 'load_failed',
          body: 'check_connection',
          onRetry: () => ref.invalidate(noticeBoardProvider),
        ),
        data: (all) {
          final shown = all.where((n) {
            return switch (_filter) {
              Filter.all => true,
              // keep the open card visible after it becomes read
              Filter.unread => !n.isRead || n.id == _openId,
              _ => n.category == _filter.name,
            };
          }).toList();
          return Column(
            children: [
              Wrap(
                spacing: Gap.s,
                children: [
                  for (final f in Filter.values)
                    ChoiceChip(
                      label: Text(context.tr(f.name)),
                      selected: _filter == f,
                      onSelected: (_) => setState(() {
                        _filter = f;
                        _openId = null;
                      }),
                    ),
                ],
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => _run(_board.refresh, 'refresh_failed'),
                  child: shown.isEmpty
                      ? Message(
                          icon: Icons.campaign_outlined,
                          title: all.isNotEmpty && _filter == Filter.unread
                              ? 'caught_up'
                              : 'empty',
                          body: 'empty_body',
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(Gap.l),
                          itemCount: shown.length,
                          itemBuilder: (_, i) {
                            final n = shown[i];
                            return NoticeCard(
                              key: ValueKey(n.id),
                              notice: n,
                              open: _openId == n.id,
                              onTap: () {
                                final opening = _openId != n.id;
                                setState(() => _openId = opening ? n.id : null);
                                if (opening) {
                                  _run(
                                    () => _board.markRead(n.id),
                                    'mark_failed',
                                  );
                                }
                              },
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
