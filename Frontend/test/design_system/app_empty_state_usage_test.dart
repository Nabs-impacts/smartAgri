import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const Map<String, List<String>> expectations = <String, List<String>>{
    'lib/features/farms/presentation/farms_page.dart': <String>[
      'AppEmptyState',
      'assets/illustrations/empty_farm.svg',
    ],
    'lib/features/farms/presentation/farm_detail_page.dart': <String>[
      'AppEmptyState',
      'assets/illustrations/empty_crop.svg',
    ],
    'lib/features/farms/presentation/plot_detail_page.dart': <String>[
      'AppEmptyState',
      'assets/illustrations/empty_crop.svg',
    ],
    'lib/features/cycles/presentation/cycle_detail_page.dart': <String>[
      'AppEmptyState',
      'assets/illustrations/empty_crop.svg',
    ],
    'lib/features/cycles/presentation/plot_timeline_page.dart': <String>[
      'AppEmptyState',
      'assets/illustrations/empty_crop.svg',
    ],
    'lib/features/diagnostics/presentation/diagnostics_history_page.dart':
        <String>['AppEmptyState', 'assets/illustrations/empty_scan.svg'],
    'lib/features/tips/presentation/tips_page.dart': <String>[
      'AppEmptyState',
      'assets/illustrations/empty_tips.svg',
      'assets/illustrations/offline.svg',
    ],
    'lib/features/home/presentation/home_active_cycles_section.dart': <String>[
      'AppEmptyState.compact',
    ],
    'lib/features/sync/presentation/sync_failed_page.dart': <String>[
      'AppEmptyState.compact',
    ],
  };

  test('each empty screen uses AppEmptyState', () {
    for (final MapEntry<String, List<String>> entry in expectations.entries) {
      final File file = File(entry.key);
      expect(file.existsSync(), isTrue, reason: entry.key);
      final String content = file.readAsStringSync();
      for (final String expected in entry.value) {
        expect(content, contains(expected), reason: '${entry.key}: $expected');
      }
    }
  });
}
