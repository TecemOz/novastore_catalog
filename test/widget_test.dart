import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:novastore_catalog/data/cart_store.dart';
import 'package:novastore_catalog/data/dummy_products.dart';
import 'package:novastore_catalog/pages/home_page.dart';
import 'package:novastore_catalog/services/product_api_service.dart';
import 'package:novastore_catalog/widgets/product_card.dart';

void main() {
  Future<void> pumpHomePage(WidgetTester tester) async {
    cartStore.clearCart();

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          productsFuture: Future.value(
            const ProductApiResponse(products: dummyProducts),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('NovaStore home page shows product catalog', (tester) async {
    await pumpHomePage(tester);

    expect(find.text('NovaStore'), findsOneWidget);
    expect(find.text('Mini Katalog'), findsOneWidget);
    expect(find.byType(ProductCard), findsWidgets);
    expect(find.text('Nova Kulaklik'), findsOneWidget);
  });

  testWidgets('Product card opens detail page', (tester) async {
    await pumpHomePage(tester);

    await tester.tap(find.text('Nova Kulaklik'));
    await tester.pumpAndSettle();

    expect(find.text('Urun Detayi'), findsOneWidget);
    expect(find.text('Sepete Ekle'), findsOneWidget);
    expect(find.text('Aciklama'), findsOneWidget);
  });

  testWidgets('Add to cart shows product in cart page', (tester) async {
    await pumpHomePage(tester);

    await tester.tap(find.text('Nova Kulaklik'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sepete Ekle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sepete Ekle'));
    await tester.pump();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Sepetim'), findsOneWidget);
    expect(find.text('Nova Kulaklik'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Cart quantity buttons update item count', (tester) async {
    await pumpHomePage(tester);

    cartStore.add(dummyProducts.first);
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Adet artir'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byTooltip('Adet azalt'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byTooltip('Urunu sil'));
    await tester.pump();
    expect(find.text('Sepetiniz bos'), findsOneWidget);
  });

  testWidgets('Checkout clears cart and shows success message', (tester) async {
    await pumpHomePage(tester);

    cartStore.add(dummyProducts.first);
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Odemeyi Onayla'));
    await tester.pump();

    expect(find.text('Odeme basarili. Siparisiniz alindi.'), findsOneWidget);
    expect(cartStore.itemCount, 0);
  });
}
