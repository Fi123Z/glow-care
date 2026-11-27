import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('GlowCare displays products and navigates to cart', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const SkinCareApp());

    expect(find.text('Your glow starts here.'), findsOneWidget);
    expect(find.text('CeraVe Moisturizing Cream'), findsOneWidget);

    await tester.tap(find.text('Cart'));
    await tester.pump();

    expect(find.text('Your bag is empty'), findsOneWidget);
    expect(find.text('Start shopping'), findsOneWidget);
  });

  testWidgets(
    'Profile skin type filters products and details show ingredients',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const SkinCareApp());

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skin type'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Oily'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.text('The Ordinary Niacinamide'), findsOneWidget);

      await tester.tap(find.text('The Ordinary Niacinamide'));
      await tester.pumpAndSettle();
      expect(find.text('KEY INGREDIENTS'), findsOneWidget);
      expect(find.text('Niacinamide'), findsOneWidget);
      expect(find.text('30 ml'), findsOneWidget);
    },
  );

  testWidgets('Home fits a 390px phone layout', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const SkinCareApp());
    await tester.pumpAndSettle();

    final searchTop = tester.getTopLeft(find.byType(TextField)).dy;
    final heroTop = tester.getTopLeft(find.text('Build my routine')).dy;
    final categoryTop = tester.getTopLeft(find.text('SHOP BY CATEGORY')).dy;
    final productsTop = tester
        .getTopLeft(find.text('CeraVe Moisturizing Cream'))
        .dy;

    expect(searchTop, lessThan(heroTop));
    expect(heroTop, lessThan(categoryTop));
    expect(categoryTop, lessThan(productsTop));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Adding a product updates the cart', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const SkinCareApp());

    await tester.tap(find.byTooltip('Add CeraVe Moisturizing Cream to cart'));
    await tester.pump();
    await tester.tap(find.text('Cart'));
    await tester.pump();

    expect(find.text('CeraVe Moisturizing Cream'), findsOneWidget);
    expect(
      find.byKey(const Key('cart-quantity-CeraVe Moisturizing Cream')),
      findsOneWidget,
    );
    final cartTotal = tester.widget<Text>(find.byKey(const Key('cart-total')));
    expect(cartTotal.data, '\$18.99');
    expect(find.text('\$18.99'), findsNWidgets(3));
  });

  testWidgets('Checkout offers card and cash payment', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const SkinCareApp());

    await tester.tap(find.byTooltip('Add CeraVe Moisturizing Cream to cart'));
    await tester.pump();
    await tester.tap(find.text('Cart'));
    await tester.pump();
    await tester.tap(find.text('Checkout & Pay'));
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('DELIVERY DETAILS'), findsOneWidget);
    expect(find.text('Credit / debit card'), findsOneWidget);
    expect(find.text('Cash on delivery'), findsOneWidget);
  });

  testWidgets('Cart content clears the phone status bar', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 59, bottom: 34);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const SkinCareApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();

    final headerTop = tester
        .getTopLeft(find.text('A LITTLE SELF-CARE, BAGGED'))
        .dy;
    expect(headerTop, greaterThanOrEqualTo(59));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Every tab fits a 320px phone', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 20, bottom: 0);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const SkinCareApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    for (final tab in ['Cart', 'Profile', 'Tracking', 'Home']) {
      await tester.tap(find.text(tab));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$tab overflowed');
    }
  });

  testWidgets('Checkout fits a small phone with the keyboard open', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 20, bottom: 0);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Manrope',
          cardTheme: const CardThemeData(
            color: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(22)),
            ),
          ),
        ),
        home: CheckoutScreen(
          cart: const {},
          total: 18.99,
          onPaymentSuccess: (_, _) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsOneWidget);

    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('Landscape phone layout clears the notch', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(
      left: 59,
      right: 59,
      bottom: 21,
    );
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const SkinCareApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    for (final tab in ['Cart', 'Profile', 'Tracking', 'Home']) {
      await tester.tap(find.text(tab));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$tab overflowed');
    }

    // The home heading should stay inside the notch insets in landscape.
    final headingLeft = tester
        .getTopLeft(find.text('Your glow starts here.'))
        .dx;
    expect(headingLeft, greaterThanOrEqualTo(59));
  });
}
