import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend_tecsys/widgets/filter_chip.dart';

void main() {
  for (final width in [280.0, 390.0, 440.0]) {
    testWidgets('filtro com nome longo cabe e continua clicável em $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var selected = false;
      const label =
          'DIST. Distribuidora com um nome muito longo para telas pequenas';
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: FilterChipWidget(
                label: label,
                isSelected: true,
                onTap: () => selected = true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byType(FilterChipWidget)).width,
        lessThanOrEqualTo(width - 30),
      );
      expect(find.text(label), findsOneWidget);
      await tester.tap(find.byType(FilterChipWidget));
      expect(selected, isTrue);
    });
  }
}
