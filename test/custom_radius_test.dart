import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:locreminder/services/unit_controller.dart';
import 'package:locreminder/widgets/custom_radius_dialog.dart';

void main() {
  group('Piecewise radius slider up to 15 km', () {
    test('starts at 100 m and reaches 15 km strictly increasing', () {
      expect(radiusSliderStops.first, minAlarmRadiusMeters);
      expect(radiusSliderStops.last, sliderMaxRadiusMeters);
      expect(sliderMaxRadiusMeters, 15000.0);

      for (var i = 1; i < radiusSliderStops.length; i++) {
        expect(radiusSliderStops[i], greaterThan(radiusSliderStops[i - 1]));
      }
    });

    test('round-trips every slider stop cleanly', () {
      for (var i = 0; i < radiusSliderStops.length; i++) {
        final stop = radiusSliderStops[i];
        final pos = radiusToSliderPosition(stop);
        expect(pos, closeTo(i.toDouble(), 1e-9));
        expect(sliderPositionToRadius(pos), stop);
      }
    });

    test('interpolates custom radii within slider range smoothly', () {
      final pos = radiusToSliderPosition(1375);
      // 1375 m is halfway between 1250 m (index 10) and 1500 m (index 11).
      expect(pos, closeTo(10.5, 1e-9));
      expect(radiusToSliderPosition(50), 0.0);
      expect(
        radiusToSliderPosition(50000),
        (radiusSliderStops.length - 1).toDouble(),
      );
    });
  });

  group('Custom radius dialog', () {
    testWidgets('accepts unlimited distances beyond 100 km (e.g. 500 km)',
        (tester) async {
      double? result;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () async {
                  result = await showCustomRadiusDialog(
                    context,
                    currentMeters: 5000,
                    unit: DistanceUnit.km,
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), '500');
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(result, 500000.0);
    });

    testWidgets('switching ft -> mi at 100 m floor submits cleanly',
        (tester) async {
      double? result;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () async {
                  result = await showCustomRadiusDialog(
                    context,
                    currentMeters: 100,
                    unit: DistanceUnit.miles,
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // Switch from ft to mi and submit.
      await tester.tap(find.text('mi'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '0.07');
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!, greaterThanOrEqualTo(minAlarmRadiusMeters));
    });
  });
}
