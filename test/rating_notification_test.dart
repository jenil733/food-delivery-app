import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/view/notification/order_notifications_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('4.5 rating renders four full stars and one half star', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: RatingStars(rating: 4.5))),
    );

    expect(find.byIcon(Icons.star_rounded), findsNWidgets(4));
    expect(find.byIcon(Icons.star_half_rounded), findsOneWidget);
    expect(find.byIcon(Icons.star_border_rounded), findsNothing);

    final halfStar = tester.widget<Icon>(find.byIcon(Icons.star_half_rounded));
    expect(halfStar.color, AppColors.secondary2);
  });

  testWidgets('notification screen shows current and earlier updates', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: OrderNotificationsScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Order confirmed'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -350));
    await tester.pumpAndSettle();

    expect(find.text('Earlier'), findsOneWidget);
    expect(find.text('20% off your next order'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
