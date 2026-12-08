import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/store.dart';
import '../core/theme.dart';

class DailyWorshipPoll extends StatelessWidget {
  const DailyWorshipPoll({super.key});

  static const _items = <(String, String)>[
    ('quran', 'قرأتُ وِردي المقرر من القرآن'),
    ('morning', 'أتممتُ أذكار الصباح'),
    ('evening', 'أتممتُ أذكار المساء'),
    ('sleep', 'قرأتُ أذكار النوم'),
    ('tasbih', 'أتممتُ تسبيحاتي'),
    ('afterPrayer', 'قرأتُ أذكار ما بعد الصلاة'),
    ('prayers', 'حافظتُ على الصلوات'),
  ];

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppStore>();
    final answers = store.dailyPollFor();
    final c = context.c;
    final monthKey = todayKey().substring(0, 7);
    final monthly = store.dailyPollHistory.entries
        .where((entry) => entry.key.startsWith(monthKey))
        .toList()
      ..sort((a, b) => b.key.compareTo(a.key));
    final now = DateTime.now();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 12, 10),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.separator.withValues(alpha: 0.55)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('استطلاع عبادات اليوم', style: TextStyle(color: c.text, fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('سجّلي ما أنجزتِه اليوم، خطوةً بخطوة.', style: TextStyle(color: c.textSecondary, fontSize: 12.5, height: 1.5)),
            const SizedBox(height: 8),
            for (final item in _items)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: c.accent,
                title: Text(item.$2, style: TextStyle(color: c.text, fontSize: 14)),
                value: answers[item.$1] ?? false,
                onChanged: (value) => store.setDailyPollItem(item.$1, value ?? false),
              ),
            Divider(color: c.separator),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(bottom: 8),
              title: Text('السجل الشهري للاستطلاع', style: TextStyle(color: c.text, fontWeight: FontWeight.w700, fontSize: 14)),
              subtitle: Text('إنجازات شهر ' + now.month.toString() + ' / ' + now.year.toString(), style: TextStyle(color: c.textSecondary, fontSize: 12)),
              children: [
                if (monthly.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text('لم تُسجّل إجابات لهذا الشهر بعد.', style: TextStyle(color: c.textSecondary)),
                  ),
                for (final entry in monthly)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(children: [
                      Expanded(child: Text(entry.key, style: TextStyle(color: c.text, fontWeight: FontWeight.w600))),
                      Text(entry.value.values.where((v) => v).length.toString() + ' / ' + _items.length.toString(),
                        style: TextStyle(color: c.accent, fontWeight: FontWeight.w700)),
                    ]),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
