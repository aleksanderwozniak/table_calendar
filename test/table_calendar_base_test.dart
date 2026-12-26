// Copyright 2019 Aleksander Woźniak
// SPDX-License-Identifier: Apache-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:simple_gesture_detector/simple_gesture_detector.dart';
import 'package:table_calendar/table_calendar.dart';

import 'common.dart';

Widget setupTestWidget(Widget child) {
  return Directionality(textDirection: TextDirection.ltr, child: child);
}

void main() {
  group('Correct days are displayed for given focusedDay when:', () {
    testWidgets('in month format, starting day is Sunday', (tester) async {
      final focusedDay = DateTime.utc(2021, 7, 15);

      await tester.pumpWidget(
        setupTestWidget(
          TableCalendarBase(
            firstDay: DateTime.utc(2021, 5, 15),
            lastDay: DateTime.utc(2021, 8, 18),
            focusedDay: focusedDay,
            dayBuilder: (context, day, focusedDay) {
              return Text('${day.day}', key: dateToKey(day));
            },
            rowHeight: 52,
            dowVisible: false,
          ),
        ),
      );

      final firstVisibleDay = DateTime.utc(2021, 6, 27);
      final lastVisibleDay = DateTime.utc(2021, 7, 31);

      final focusedDayKey = dateToKey(focusedDay);
      final firstVisibleDayKey = dateToKey(firstVisibleDay);
      final lastVisibleDayKey = dateToKey(lastVisibleDay);

      final startOOBKey = dateToKey(
        firstVisibleDay.subtract(const Duration(days: 1)),
      );
      final endOOBKey = dateToKey(lastVisibleDay.add(const Duration(days: 1)));

      expect(find.byKey(focusedDayKey), findsOneWidget);
      expect(find.byKey(firstVisibleDayKey), findsOneWidget);
      expect(find.byKey(lastVisibleDayKey), findsOneWidget);

      expect(find.byKey(startOOBKey), findsNothing);
      expect(find.byKey(endOOBKey), findsNothing);
    });

    testWidgets('in two weeks format, starting day is Sunday', (tester) async {
      final focusedDay = DateTime.utc(2021, 7, 15);

      await tester.pumpWidget(
        setupTestWidget(
          TableCalendarBase(
            firstDay: DateTime.utc(2021, 5, 15),
            lastDay: DateTime.utc(2021, 8, 18),
            focusedDay: focusedDay,
            dayBuilder: (context, day, focusedDay) {
              return Text('${day.day}', key: dateToKey(day));
            },
            rowHeight: 52,
            dowVisible: false,
            calendarFormat: CalendarFormat.twoWeeks,
          ),
        ),
      );

      final firstVisibleDay = DateTime.utc(2021, 7, 4);
      final lastVisibleDay = DateTime.utc(2021, 7, 17);

      final focusedDayKey = dateToKey(focusedDay);
      final firstVisibleDayKey = dateToKey(firstVisibleDay);
      final lastVisibleDayKey = dateToKey(lastVisibleDay);

      final startOOBKey = dateToKey(
        firstVisibleDay.subtract(const Duration(days: 1)),
      );
      final endOOBKey = dateToKey(lastVisibleDay.add(const Duration(days: 1)));

      expect(find.byKey(focusedDayKey), findsOneWidget);
      expect(find.byKey(firstVisibleDayKey), findsOneWidget);
      expect(find.byKey(lastVisibleDayKey), findsOneWidget);

      expect(find.byKey(startOOBKey), findsNothing);
      expect(find.byKey(endOOBKey), findsNothing);
    });

    testWidgets('in week format, starting day is Sunday', (tester) async {
      final focusedDay = DateTime.utc(2021, 7, 15);

      await tester.pumpWidget(
        setupTestWidget(
          TableCalendarBase(
            firstDay: DateTime.utc(2021, 5, 15),
            lastDay: DateTime.utc(2021, 8, 18),
            focusedDay: focusedDay,
            dayBuilder: (context, day, focusedDay) {
              return Text('${day.day}', key: dateToKey(day));
            },
            rowHeight: 52,
            dowVisible: false,
            calendarFormat: CalendarFormat.week,
          ),
        ),
      );

      final firstVisibleDay = DateTime.utc(2021, 7, 11);
      final lastVisibleDay = DateTime.utc(2021, 7, 17);

      final focusedDayKey = dateToKey(focusedDay);
      final firstVisibleDayKey = dateToKey(firstVisibleDay);
      final lastVisibleDayKey = dateToKey(lastVisibleDay);

      final startOOBKey = dateToKey(
        firstVisibleDay.subtract(const Duration(days: 1)),
      );
      final endOOBKey = dateToKey(lastVisibleDay.add(const Duration(days: 1)));

      expect(find.byKey(focusedDayKey), findsOneWidget);
      expect(find.byKey(firstVisibleDayKey), findsOneWidget);
      expect(find.byKey(lastVisibleDayKey), findsOneWidget);

      expect(find.byKey(startOOBKey), findsNothing);
      expect(find.byKey(endOOBKey), findsNothing);
    });

    testWidgets('in month format, starting day is Monday', (tester) async {
      final focusedDay = DateTime.utc(2021, 7, 15);

      await tester.pumpWidget(
        setupTestWidget(
          TableCalendarBase(
            firstDay: DateTime.utc(2021, 5, 15),
            lastDay: DateTime.utc(2021, 8, 18),
            focusedDay: focusedDay,
            dayBuilder: (context, day, focusedDay) {
              return Text('${day.day}', key: dateToKey(day));
            },
            rowHeight: 52,
            dowVisible: false,
            startingDayOfWeek: StartingDayOfWeek.monday,
          ),
        ),
      );

      final firstVisibleDay = DateTime.utc(2021, 6, 28);
      final lastVisibleDay = DateTime.utc(2021, 8);

      final focusedDayKey = dateToKey(focusedDay);
      final firstVisibleDayKey = dateToKey(firstVisibleDay);
      final lastVisibleDayKey = dateToKey(lastVisibleDay);

      final startOOBKey = dateToKey(
        firstVisibleDay.subtract(const Duration(days: 1)),
      );
      final endOOBKey = dateToKey(lastVisibleDay.add(const Duration(days: 1)));

      expect(find.byKey(focusedDayKey), findsOneWidget);
      expect(find.byKey(firstVisibleDayKey), findsOneWidget);
      expect(find.byKey(lastVisibleDayKey), findsOneWidget);

      expect(find.byKey(startOOBKey), findsNothing);
      expect(find.byKey(endOOBKey), findsNothing);
    });

    testWidgets('in two weeks format, starting day is Monday', (tester) async {
      final focusedDay = DateTime.utc(2021, 7, 15);

      await tester.pumpWidget(
        setupTestWidget(
          TableCalendarBase(
            firstDay: DateTime.utc(2021, 5, 15),
            lastDay: DateTime.utc(2021, 8, 18),
            focusedDay: focusedDay,
            dayBuilder: (context, day, focusedDay) {
              return Text('${day.day}', key: dateToKey(day));
            },
            rowHeight: 52,
            dowVisible: false,
            calendarFormat: CalendarFormat.twoWeeks,
            startingDayOfWeek: StartingDayOfWeek.monday,
          ),
        ),
      );

      final firstVisibleDay = DateTime.utc(2021, 7, 5);
      final lastVisibleDay = DateTime.utc(2021, 7, 18);

      final focusedDayKey = dateToKey(focusedDay);
      final firstVisibleDayKey = dateToKey(firstVisibleDay);
      final lastVisibleDayKey = dateToKey(lastVisibleDay);

      final startOOBKey = dateToKey(
        firstVisibleDay.subtract(const Duration(days: 1)),
      );
      final endOOBKey = dateToKey(lastVisibleDay.add(const Duration(days: 1)));

      expect(find.byKey(focusedDayKey), findsOneWidget);
      expect(find.byKey(firstVisibleDayKey), findsOneWidget);
      expect(find.byKey(lastVisibleDayKey), findsOneWidget);

      expect(find.byKey(startOOBKey), findsNothing);
      expect(find.byKey(endOOBKey), findsNothing);
    });

    testWidgets('in week format, starting day is Monday', (tester) async {
      final focusedDay = DateTime.utc(2021, 7, 15);

      await tester.pumpWidget(
        setupTestWidget(
          TableCalendarBase(
            firstDay: DateTime.utc(2021, 5, 15),
            lastDay: DateTime.utc(2021, 8, 18),
            focusedDay: focusedDay,
            dayBuilder: (context, day, focusedDay) {
              return Text('${day.day}', key: dateToKey(day));
            },
            rowHeight: 52,
            dowVisible: false,
            calendarFormat: CalendarFormat.week,
            startingDayOfWeek: StartingDayOfWeek.monday,
          ),
        ),
      );

      final firstVisibleDay = DateTime.utc(2021, 7, 12);
      final lastVisibleDay = DateTime.utc(2021, 7, 18);

      final focusedDayKey = dateToKey(focusedDay);
      final firstVisibleDayKey = dateToKey(firstVisibleDay);
      final lastVisibleDayKey = dateToKey(lastVisibleDay);

      final startOOBKey = dateToKey(
        firstVisibleDay.subtract(const Duration(days: 1)),
      );
      final endOOBKey = dateToKey(lastVisibleDay.add(const Duration(days: 1)));

      expect(find.byKey(focusedDayKey), findsOneWidget);
      expect(find.byKey(firstVisibleDayKey), findsOneWidget);
      expect(find.byKey(lastVisibleDayKey), findsOneWidget);

      expect(find.byKey(startOOBKey), findsNothing);
      expect(find.byKey(endOOBKey), findsNothing);
    });
  });

  group('Correct page is kept and reported when:', () {
    final focusedDay = DateTime.utc(2021, 7, 15);
    late List<DateTime> reportedDays;

    setUp(() => reportedDays = []);

    Widget createCalendar({
      required DateTime firstDay,
      DateTime? lastDay,
      DateTime? focusedDay,
      CalendarFormat calendarFormat = CalendarFormat.month,
    }) {
      return setupTestWidget(
        TableCalendarBase(
          firstDay: firstDay,
          lastDay: lastDay ?? DateTime.utc(2021, 12, 31),
          focusedDay: focusedDay ?? DateTime.utc(2021, 7, 15),
          calendarFormat: calendarFormat,
          onPageChanged: reportedDays.add,
          dayBuilder: (context, day, focusedDay) {
            return Text('${day.day}', key: dateToKey(day));
          },
          rowHeight: 52,
          dowVisible: false,
        ),
      );
    }

    testWidgets('in month format, firstDay is changed', (tester) async {
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 5, 15)));
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021)));
      await tester.pumpAndSettle();

      expect(find.byKey(dateToKey(focusedDay)), findsOneWidget);
      expect(reportedDays, isEmpty);

      await tester.timedDrag(find.byType(PageView), const Offset(-500, 0), const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      expect(reportedDays, [DateTime.utc(2021, 8)]);
    });

    testWidgets('in two weeks format, firstDay is changed by one week', (tester) async {
      await tester.pumpWidget(
        createCalendar(firstDay: DateTime.utc(2021, 5, 16), calendarFormat: CalendarFormat.twoWeeks),
      );
      await tester.pumpWidget(
        createCalendar(firstDay: DateTime.utc(2021, 5, 23), calendarFormat: CalendarFormat.twoWeeks),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(dateToKey(DateTime.utc(2021, 7, 4))), findsOneWidget);
      expect(find.byKey(dateToKey(DateTime.utc(2021, 7, 17))), findsOneWidget);
      expect(reportedDays, isEmpty);
    });

    testWidgets('firstDay is changed and the first swipe returns to the old last page', (tester) async {
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 7), lastDay: DateTime.utc(2021, 8, 31)));
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 5)));
      await tester.pumpAndSettle();

      // Move past the middle of the page at once, without any smaller update before it
      final gesture = await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(50, 0));
      await gesture.moveBy(const Offset(500, 0));
      await gesture.up();
      await tester.pumpAndSettle();

      expect(reportedDays, [DateTime.utc(2021, 6)]);
    });

    testWidgets('firstDay and focusedDay are changed together', (tester) async {
      final newFocusedDay = DateTime.utc(2021, 9, 10);

      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 5)));
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021), focusedDay: newFocusedDay));
      await tester.pumpAndSettle();

      expect(find.byKey(dateToKey(newFocusedDay)), findsOneWidget);
      expect(reportedDays, isEmpty);
    });

    testWidgets('firstDay is changed before the first layout', (tester) async {
      final firstDay = ValueNotifier(DateTime.utc(2021, 7, 15));

      await tester.pumpWidget(
        MaterialApp(
          initialRoute: '/details',
          routes: {
            '/': (context) => ValueListenableBuilder(
              valueListenable: firstDay,
              builder: (context, value, child) => createCalendar(firstDay: value),
            ),
            '/details': (context) => const SizedBox(),
          },
        ),
      );

      firstDay.value = DateTime.utc(2021);
      await tester.pump();

      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();

      expect(find.byKey(dateToKey(focusedDay)), findsOneWidget);
      expect(reportedDays, isEmpty);
    });

    testWidgets('firstDay is changed within the same page during a swipe', (tester) async {
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 5)));

      final gesture = await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-50, 0));
      await gesture.moveBy(const Offset(-200, 0));
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 5, 2)));
      await gesture.moveBy(const Offset(-300, 0));
      await gesture.up();
      await tester.pumpAndSettle();

      expect(reportedDays, [DateTime.utc(2021, 8)]);
    });

    testWidgets('firstDay is changed within the same page and focusedDay is animated', (tester) async {
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021, 5)));
      await tester.pumpWidget(
        createCalendar(firstDay: DateTime.utc(2021, 5, 2), focusedDay: DateTime.utc(2021, 8, 15)),
      );
      await tester.pump(const Duration(milliseconds: 50));

      // Both pages are visible during the animation
      expect(find.byType(Table), findsNWidgets(2));

      await tester.pumpAndSettle();
      expect(find.byKey(dateToKey(DateTime.utc(2021, 8, 15))), findsOneWidget);
    });

    testWidgets('calendarFormat is changed', (tester) async {
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021)));
      await tester.pumpWidget(createCalendar(firstDay: DateTime.utc(2021), calendarFormat: CalendarFormat.week));
      await tester.pumpAndSettle();

      await tester.timedDrag(find.byType(PageView), const Offset(-500, 0), const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      expect(reportedDays, [DateTime.utc(2021, 7, 22)]);
    });
  });

  testWidgets('Callbacks return expected values', (tester) async {
    DateTime focusedDay = DateTime.utc(2021, 7, 15);
    final nextMonth = focusedDay.add(const Duration(days: 31)).month;

    bool calendarCreatedFlag = false;
    SwipeDirection? verticalSwipeDirection;

    await tester.pumpWidget(
      setupTestWidget(
        TableCalendarBase(
          firstDay: DateTime.utc(2021, 5, 15),
          lastDay: DateTime.utc(2021, 8, 18),
          focusedDay: focusedDay,
          dayBuilder: (context, day, focusedDay) {
            return Text('${day.day}', key: dateToKey(day));
          },
          onCalendarCreated: (pageController) {
            calendarCreatedFlag = true;
          },
          onPageChanged: (focusedDay2) {
            focusedDay = focusedDay2;
          },
          onVerticalSwipe: (direction) {
            verticalSwipeDirection = direction;
          },
          rowHeight: 52,
          dowVisible: false,
        ),
      ),
    );

    expect(calendarCreatedFlag, true);

    // Swipe left
    await tester.drag(find.byKey(dateToKey(focusedDay)), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(focusedDay.month, nextMonth);

    // Swipe up
    await tester.drag(find.byKey(dateToKey(focusedDay)), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(verticalSwipeDirection, SwipeDirection.up);
  });

  testWidgets(
    'Throw AssertionError when TableCalendarBase is built with dowVisible and dowBuilder, but dowHeight is absent',
    (tester) async {
      expect(() async {
        await tester.pumpWidget(
          setupTestWidget(
            TableCalendarBase(
              firstDay: DateTime.utc(2021, 5, 15),
              lastDay: DateTime.utc(2021, 8, 18),
              focusedDay: DateTime.utc(2021, 7, 15),
              dayBuilder: (context, day, focusedDay) {
                return Text('${day.day}', key: dateToKey(day));
              },
              rowHeight: 52,
              dowBuilder: (context, day) {
                return Text('${day.weekday}');
              },
            ),
          ),
        );
      }, throwsAssertionError);
    },
  );
}
