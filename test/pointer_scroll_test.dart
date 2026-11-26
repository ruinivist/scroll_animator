import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scroll_animator/scroll_animator.dart';

void main() {
  // DDC rejects final parameters in test entrypoints.
  // ignore: prefer_final_parameters
  testWidgets('a settled wheel animation can reverse', (tester) async {
    final controller = AnimatedScrollController(
      animationFactory: const ChromiumEaseInOut(),
    );
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: SingleChildScrollView(
          controller: controller,
          child: const SizedBox(height: 2000),
        ),
      ),
    );
    final bottom = controller.position.maxScrollExtent;
    controller.jumpTo(bottom);
    await tester.pump();

    for (final (dy, expected) in [(-20.0, bottom - 20), (40.0, bottom)]) {
      await tester.sendEventToBinding(
        PointerScrollEvent(
          position: const Offset(100, 100),
          scrollDelta: Offset(0, dy),
        ),
      );
      await tester.pumpAndSettle();
      expect(controller.offset, expected);
    }
  });
}
