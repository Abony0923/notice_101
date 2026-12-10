import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme.dart';
import '../domain/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.open,
    required this.onTap,
  });

  final Notice notice;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bn = context.locale.languageCode == 'bn';
    final unread = !notice.isRead;
    final time = DateFormat.jm(context.locale.languageCode)
        .format(DateFormat('HH:mm:ss', 'en').parse(notice.publishedAt));
    return Opacity(
      opacity: unread || open ? 1 : 0.6,
      child: Card.outlined(
        margin: const EdgeInsets.only(bottom: Gap.m),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    unread ? Icons.mark_email_unread : Icons.drafts_outlined,
                  ),
                  title: Text(
                    bn ? notice.titleBn : notice.titleEn,
                    style: TextStyle(
                      fontWeight: unread ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  subtitle: Text('$time, ${context.tr(notice.category)}'),
                  trailing: unread ? Text(context.tr('new')) : null,
                ),
                if (open)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(Gap.l),
                    child: Text(bn ? notice.bodyBn : notice.bodyEn),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Skeleton extends StatelessWidget {
  const Skeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget box(double w, double h) => Container(
      width: w,
      height: h,
      margin: const EdgeInsets.only(bottom: Gap.s),
      color: color,
    );
    return ListView(
      padding: const EdgeInsets.all(Gap.l),
      children: [
        for (var i = 0; i < 5; i++)
          Row(
            children: [
              box(48, 48),
              const SizedBox(width: Gap.m),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [box(200, 12), box(120, 12)],
              ),
            ],
          ),
      ],
    );
  }
}

/// Empty and error views. Scrollable so pull to refresh still works.
class Message extends StatelessWidget {
  const Message({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.onRetry,
  });

  final IconData icon;
  final String title;
  final String body;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(Gap.l),
      child: Column(
        children: [
          Icon(icon, size: 64),
          const SizedBox(height: Gap.m),
          Text(
            context.tr(title),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: Gap.s),
          Text(context.tr(body), textAlign: TextAlign.center),
          if (onRetry != null)
            FilledButton(onPressed: onRetry, child: Text(context.tr('retry'))),
        ],
      ),
    ),
  );
}
