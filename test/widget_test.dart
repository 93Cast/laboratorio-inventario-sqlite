import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/main.dart';

void main() {
  testWidgets('La aplicación inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const InventarioApp());

    expect(find.text('Inventario'), findsOneWidget);
  });
}