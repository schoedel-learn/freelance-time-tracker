import 'package:flutter_test/flutter_test.dart';
import 'package:freelance_time_tracker/models/project.dart';
import 'package:freelance_time_tracker/models/time_log.dart';

void main() {
  group('TimeLog', () {
    test('getDuration returns correct duration', () {
      final start = DateTime(2025, 1, 1, 9, 0, 0);
      final end = DateTime(2025, 1, 1, 10, 30, 0);
      final timeLog = TimeLog(startTime: start, endTime: end);

      expect(timeLog.getDuration(), equals(const Duration(hours: 1, minutes: 30)));
    });

    test('getDuration handles zero-length log', () {
      final now = DateTime(2025, 6, 1, 12, 0, 0);
      final timeLog = TimeLog(startTime: now, endTime: now);

      expect(timeLog.getDuration(), equals(Duration.zero));
    });
  });

  group('Project', () {
    Project makeProject({
      String name = 'Test Project',
      double hourlyRate = 50.0,
      int totalTimeInSeconds = 0,
      List<TimeLog>? timeLogs,
    }) {
      return Project(
        name: name,
        hourlyRate: hourlyRate,
        deadline: DateTime(2025, 12, 31),
        clientEmail: 'client@example.com',
        totalTimeInSeconds: totalTimeInSeconds,
        timeLogs: timeLogs ?? [],
      );
    }

    test('getTotalDuration converts seconds to Duration correctly', () {
      final project = makeProject(totalTimeInSeconds: 3600);
      expect(project.getTotalDuration(), equals(const Duration(hours: 1)));
    });

    test('getTotalDuration is zero when no time logged', () {
      final project = makeProject();
      expect(project.getTotalDuration(), equals(Duration.zero));
    });

    test('getTotalBill calculates hourly rate × hours', () {
      // 2 hours at \$60/hr = \$120
      final project = makeProject(hourlyRate: 60.0, totalTimeInSeconds: 7200);
      expect(project.getTotalBill(), closeTo(120.0, 0.001));
    });

    test('getTotalBill is zero when no time logged', () {
      final project = makeProject(hourlyRate: 75.0);
      expect(project.getTotalBill(), equals(0.0));
    });

    test('addTimeLog updates totalTimeInSeconds', () {
      final project = makeProject();
      final log = TimeLog(
        startTime: DateTime(2025, 1, 1, 9, 0),
        endTime: DateTime(2025, 1, 1, 10, 0),
      );

      project.addTimeLog(log);

      expect(project.totalTimeInSeconds, equals(3600));
      expect(project.timeLogs, hasLength(1));
    });

    test('addTimeLog accumulates multiple logs', () {
      final project = makeProject();
      project.addTimeLog(TimeLog(
        startTime: DateTime(2025, 1, 1, 9, 0),
        endTime: DateTime(2025, 1, 1, 10, 0), // 1 h
      ));
      project.addTimeLog(TimeLog(
        startTime: DateTime(2025, 1, 1, 14, 0),
        endTime: DateTime(2025, 1, 1, 14, 30), // 30 min
      ));

      expect(project.totalTimeInSeconds, equals(5400)); // 1.5 h
      expect(project.timeLogs, hasLength(2));
    });
  });
}
