import 'package:flutter/material.dart';
import '../page_scaffold.dart';
import 'lists.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LargePage(
      title: 'الأذكار',
      subtitle: 'أذكار من القرآن والسنة',
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          sliver: SliverList.list(children: [
            _DhikrTile(title: 'أذكار الصباح', subtitle: 'أذكار الصباح كاملة', icon: Icons.wb_twilight_rounded, onTap: () => _open(context, const AdhkarScreen(kind: 'morning'))),
            _DhikrTile(title: 'أذكار المساء', subtitle: 'أذكار المساء كاملة', icon: Icons.nights_stay_rounded, onTap: () => _open(context, const AdhkarScreen(kind: 'evening'))),
            _DhikrTile(title: 'أذكار النوم', subtitle: 'ما يقال عند النوم', icon: Icons.bedtime_rounded, onTap: () => _open(context, const HisnChapterByTitle(title: 'أذكار النوم', heading: 'أذكار النوم'))),
            _DhikrTile(title: 'أذكار بعد الصلاة', subtitle: 'الأذكار بعد الصلوات المفروضة', icon: Icons.mosque_rounded, onTap: () => _open(context, const HisnChapterByTitle(title: 'بعد السلام من الصلاة', heading: 'أذكار بعد الصلاة'))),
            _DhikrTile(title: 'حصن المسلم', subtitle: 'تصفّح أبواب الأذكار والأدعية', icon: Icons.menu_book_rounded, onTap: () => _open(context, const HisnScreen())),
          ]),
        ),
      ],
    );
  }

  static void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }
}

class _DhikrTile extends StatelessWidget {
  const _DhikrTile({required this.title, required this.subtitle, required this.icon, required this.onTap});
  final String title, subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        leading: CircleAvatar(backgroundColor: accent.withValues(alpha: 0.13), child: Icon(icon, color: accent)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.chevron_left_rounded, color: accent),
        onTap: onTap,
      ),
    );
  }
}
