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
    ('prayers', 'حافظتُ على الصلوات'),
  ];

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppStore>();
    final answers = store.dailyPollFor();
    final c = context.c;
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
            Text('تابعي إنجازك اليومي، وتذكّري أن أحب الأعمال إلى الله أدومها وإن قلّ.', style: TextStyle(color: c.textSecondary, fontSize: 12.5, height: 1.5)),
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
            if (store.dailyPollHistory.length > 1) ...[
              Divider(color: c.separator),
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: 8),
                title: Text('سجل العبادات السابقة', style: TextStyle(color: c.text, fontWeight: FontWeight.w700, fontSize: 14)),
                subtitle: Text('عرض ما سجّلتِه في الأيام الماضية', style: TextStyle(color: c.textSecondary, fontSize: 12)),
                children: [
                  for (final entry in store.dailyPollHistory.entries.skip(1).take(30))
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(children: [
                        Expanded(child: Text(entry.key, style: TextStyle(color: c.text, fontWeight: FontWeight.w600))),
                        Text('${entry.value.values.where((v) => v).length} / ${_items.length}', style: TextStyle(color: c.accent, fontWeight: FontWeight.w700)),
                      ]),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
