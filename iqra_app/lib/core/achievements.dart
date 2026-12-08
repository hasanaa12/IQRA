import 'package:flutter/material.dart';

import 'store.dart';

class Milestone {
  const Milestone(this.id, this.title, this.how, this.icon, this.value, this.target);
  final String id, title, how;
  final IconData icon;
  final int value, target;
  bool get unlocked => value >= target;
  double get progress => target == 0 ? 1 : (value / target).clamp(0, 1).toDouble();
}

/// Gentle milestones computed from what the person has done. Nothing is sent anywhere.
List<Milestone> milestonesFor(AppStore s) {
  final totalPages = s.daysRead.values.fold<int>(0, (a, b) => a + b);
  final salah = s.salah;
  var fullDays = 0;
  var best = 0, run = 0;
  final keys = salah.keys.toList()..sort();
  for (final k in keys) {
    if ((salah[k]?.length ?? 0) >= 5) {
      fullDays++;
      run++;
      if (run > best) best = run;
    } else {
      run = 0;
    }
  }
  return [
    Milestone('first', 'أول صفحة', 'قرأتِ صفحتك الأولى', Icons.auto_stories_rounded, totalPages, 1),
    Milestone('p50', 'خمسون صفحة', 'قراءة ٥٠ صفحة', Icons.menu_book_rounded, totalPages, 50),
    Milestone('p300', 'ثلاثمئة صفحة', 'قراءة ٣٠٠ صفحة', Icons.collections_bookmark_rounded, totalPages, 300),
    Milestone('khatam', 'إتمام ختمة', 'إتمام قراءة القرآن الكريم', Icons.emoji_events_rounded, s.khatams, 1),
    Milestone('s3', 'ثلاثة أيام', 'قراءة القرآن ثلاثة أيام متتالية', Icons.local_fire_department_rounded, s.streak, 3),
    Milestone('s7', 'أسبوع من القراءة', 'قراءة القرآن سبعة أيام متتالية', Icons.local_fire_department_rounded, s.streak, 7),
    Milestone('s30', 'ثلاثون يوماً', 'قراءة القرآن ثلاثين يوماً متتالياً', Icons.whatshot_rounded, s.streak, 30),
    Milestone('dhikr', 'ألف تسبيحة', 'إتمام ألف تسبيحة', Icons.touch_app_rounded, s.tasbihTotal, 1000),
    Milestone('salah1', 'المحافظة على الصلوات', 'تسجيل الصلوات الخمس في يوم واحد', Icons.check_circle_rounded, fullDays, 1),
    Milestone('salah7', 'ثبات في الصلاة', 'تسجيل الصلوات الخمس سبعة أيام متتالية', Icons.mosque_rounded, best, 7),
  ];
}
