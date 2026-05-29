import 'package:flutter_test/flutter_test.dart';

import 'package:usedev_uninassau/main.dart';

void main() {
  testWidgets('Renderiza a tela inicial', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Promos Especiais'), findsOneWidget);
    expect(find.text('Entrar'), findsNothing);
  });
}
