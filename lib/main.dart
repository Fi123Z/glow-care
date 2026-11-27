import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import 'dart:async';

void main() {
  runApp(const SkinCareApp());
}

class AppColors {
  AppColors._();

  static const canvas = Color(0xFFFBF7F3);
  static const surface = Color(0xFFFFFDFB);
  static const ink = Color(0xFF34242C);
  static const muted = Color(0xFF8C7B82);
  static const accent = Color(0xFFDD5578);
  static const accentSoft = Color(0xFFF8E6EC);
  static const line = Color(0xFFF0E4E6);
  static const deep = Color(0xFF3A2531);
}

class AppType {
  AppType._();

  static const eyebrow = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 10.5,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.8,
    color: AppColors.muted,
  );

  static const hero = TextStyle(
    fontFamily: 'Playfair',
    fontSize: 38,
    fontWeight: FontWeight.w600,
    height: 1.06,
    letterSpacing: -0.8,
    color: AppColors.ink,
  );

  static const pageTitle = TextStyle(
    fontFamily: 'Playfair',
    fontSize: 38,
    fontWeight: FontWeight.w600,
    height: 1.08,
    letterSpacing: -0.8,
    color: AppColors.ink,
  );

  static const sectionTitle = TextStyle(
    fontFamily: 'Playfair',
    fontSize: 23,
    fontWeight: FontWeight.w600,
    height: 1.15,
    letterSpacing: -0.4,
    color: AppColors.ink,
  );

  static const cardTitle = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    height: 1.28,
    letterSpacing: -0.15,
    color: AppColors.ink,
  );

  static const body = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.55,
    color: AppColors.ink,
  );

  static const bodySmall = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    height: 1.45,
    color: AppColors.muted,
  );

  static const price = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 13.5,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.2,
    color: AppColors.ink,
  );
}

class SkinCareApp extends StatelessWidget {
  const SkinCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          surface: AppColors.surface,
        ).copyWith(
          primary: AppColors.accent,
          onPrimary: Colors.white,
          secondary: AppColors.deep,
          onSecondary: Colors.white,
          secondaryContainer: AppColors.accentSoft,
          onSecondaryContainer: AppColors.ink,
          surface: AppColors.surface,
          onSurface: AppColors.ink,
          outline: AppColors.line,
          outlineVariant: AppColors.line,
        );

    const textTheme = TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Playfair',
        fontSize: 46,
        fontWeight: FontWeight.w600,
        height: 1.04,
        letterSpacing: -1.2,
        color: AppColors.ink,
      ),
      displayMedium: TextStyle(
        fontFamily: 'Playfair',
        fontSize: 38,
        fontWeight: FontWeight.w600,
        height: 1.06,
        letterSpacing: -0.8,
        color: AppColors.ink,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Playfair',
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 1.1,
        letterSpacing: -0.6,
        color: AppColors.ink,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Playfair',
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.15,
        letterSpacing: -0.5,
        color: AppColors.ink,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Playfair',
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.35,
        color: AppColors.ink,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Playfair',
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.3,
        color: AppColors.ink,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: AppColors.ink,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.55,
        color: AppColors.ink,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.5,
        color: AppColors.ink,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 12.5,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: AppColors.muted,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
        color: AppColors.ink,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: AppColors.ink,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.6,
        color: AppColors.muted,
      ),
    );

    return MaterialApp(
      title: 'GlowCare',
      builder: (context, child) {
        // Keep the layout readable on phone screens while still honoring
        // moderate system text-size preferences.
        return MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: child!,
        );
      },
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Manrope',
        colorScheme: colorScheme,
        textTheme: textTheme,
        visualDensity: VisualDensity.standard,
        scaffoldBackgroundColor: AppColors.canvas,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.canvas,
          surfaceTintColor: Colors.transparent,
          foregroundColor: AppColors.ink,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleSpacing: 20,
          iconTheme: IconThemeData(color: AppColors.ink, size: 22),
          actionsIconTheme: IconThemeData(color: AppColors.ink, size: 22),
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
            systemNavigationBarColor: AppColors.canvas,
            systemNavigationBarIconBrightness: Brightness.dark,
            systemNavigationBarDividerColor: Colors.transparent,
          ),
          titleTextStyle: TextStyle(
            fontFamily: 'Playfair',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
            color: AppColors.ink,
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          height: 68,
          indicatorColor: AppColors.accentSoft,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontFamily: 'Manrope',
              fontSize: 10.5,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: states.contains(WidgetState.selected)
                  ? AppColors.ink
                  : AppColors.muted,
            ),
          ),
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              size: 22,
              color: states.contains(WidgetState.selected)
                  ? AppColors.accent
                  : AppColors.muted,
            ),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            elevation: 0,
            minimumSize: const Size(0, 50),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            textStyle: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            elevation: 0,
            minimumSize: const Size(0, 52),
            textStyle: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.ink,
            side: const BorderSide(color: AppColors.line),
            minimumSize: const Size(0, 48),
            textStyle: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.accent,
            textStyle: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(foregroundColor: AppColors.ink),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 17,
          ),
          hintStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFFA3939A),
          ),
          labelStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.muted,
          ),
          floatingLabelStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppColors.accent,
          ),
          prefixIconColor: AppColors.muted,
          suffixIconColor: AppColors.muted,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.line),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.line),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.accent, width: 1.4),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFC5485F)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFC5485F), width: 1.4),
          ),
        ),
        cardTheme: CardThemeData(
          color: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: AppColors.line),
          ),
        ),
        listTileTheme: const ListTileThemeData(
          iconColor: AppColors.muted,
          textColor: AppColors.ink,
          titleTextStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
          subtitleTextStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.muted,
          ),
        ),
        dialogTheme: const DialogThemeData(
          backgroundColor: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          insetPadding: EdgeInsets.symmetric(horizontal: 24),
          titleTextStyle: TextStyle(
            fontFamily: 'Playfair',
            fontSize: 24,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
            color: AppColors.ink,
          ),
          contentTextStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.55,
            color: AppColors.ink,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(26)),
          ),
        ),
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          modalBackgroundColor: AppColors.surface,
          modalBarrierColor: Color(0x66000000),
          dragHandleColor: Color(0xFFDCCDD1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: AppColors.line,
          thickness: 1,
          space: 1,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.accent,
          linearTrackColor: AppColors.accentSoft,
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.deep,
          actionTextColor: Color(0xFFF3B9CA),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          contentTextStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        tooltipTheme: const TooltipThemeData(
          decoration: BoxDecoration(
            color: AppColors.deep,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          textStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        badgeTheme: const BadgeThemeData(
          backgroundColor: AppColors.accent,
          textColor: Colors.white,
          textStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 9,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Product {
  final String name;
  final String description;
  final String imageUrl;
  final double price;
  final String brand;
  final String type;
  final String category;
  final List<String> skinTypes;
  final List<String> ingredients;
  final String size;
  final double rating;

  const Product({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.brand,
    required this.type,
    required this.category,
    required this.skinTypes,
    required this.ingredients,
    required this.size,
    this.rating = 4.8,
  });
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 16 ? digits.substring(0, 16) : digits;
    final buffer = StringBuffer();
    for (var index = 0; index < limited.length; index++) {
      if (index > 0 && index % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(limited[index]);
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 4 ? digits.substring(0, 4) : digits;
    final text = limited.length > 2
        ? '${limited.substring(0, 2)}/${limited.substring(2)}'
        : limited;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.cart,
    required this.total,
    required this.onPaymentSuccess,
  });

  final Map<Product, int> cart;
  final double total;
  final void Function(String name, String address) onPaymentSuccess;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cardController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  String _paymentMethod = 'Card';
  bool _isPaying = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cardController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  String? _requiredText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? _validateCard(String? value) {
    final digits = value?.replaceAll(RegExp(r'\D'), '') ?? '';
    if (digits.length < 16) {
      return 'Enter a valid 16-digit card number';
    }
    return null;
  }

  String? _validateExpiry(String? value) {
    final match = RegExp(r'^(\d{2})/(\d{2})$').firstMatch(value ?? '');
    if (match == null) {
      return 'Use MM/YY';
    }
    final month = int.parse(match.group(1)!);
    if (month < 1 || month > 12) {
      return 'Enter a valid month';
    }
    return null;
  }

  Future<void> _pay() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isPaying = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) {
      return;
    }

    setState(() => _isPaying = false);
    widget.onPaymentSuccess(
      _nameController.text.trim(),
      _addressController.text.trim(),
    );
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
          title: const Text('Order confirmed'),
          content: Text(
            'Thank you, ${_nameController.text.trim()}!\n'
            'Your ${_paymentMethod == 'Card' ? 'payment' : 'cash on delivery'} '
            'order for \$${widget.total.toStringAsFixed(2)} is confirmed.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Widget _paymentField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    Iterable<String>? autofillHints,
    List<TextInputFormatter>? inputFormatters,
    String? hintText,
  }) {
    return TextFormField(
      controller: controller,
      style: AppType.body,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: Icon(icon, size: 20),
      ),
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      inputFormatters: inputFormatters,
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SafeArea(
        top: false,
        child: AutofillGroup(
          child: Form(
            key: _formKey,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                const Text('DELIVERY DETAILS', style: AppType.eyebrow),
                const SizedBox(height: 12),
                _paymentField(
                  controller: _nameController,
                  label: 'Full name',
                  icon: Icons.person_outline,
                  validator: _requiredText,
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                ),
                const SizedBox(height: 12),
                _paymentField(
                  controller: _phoneController,
                  label: 'Phone number',
                  icon: Icons.phone_outlined,
                  validator: (value) {
                    final digits = value?.replaceAll(RegExp(r'\D'), '') ?? '';
                    return digits.length < 7
                        ? 'Enter a valid phone number'
                        : null;
                  },
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.telephoneNumber],
                ),
                const SizedBox(height: 12),
                _paymentField(
                  controller: _addressController,
                  label: 'Delivery address',
                  icon: Icons.location_on_outlined,
                  validator: _requiredText,
                  keyboardType: TextInputType.streetAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.fullStreetAddress],
                  hintText: 'Street, district, Phnom Penh',
                ),
                const SizedBox(height: 20),
                const Text('PAYMENT METHOD', style: AppType.eyebrow),
                const SizedBox(height: 12),
                Material(
                  color: AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: const BorderSide(color: AppColors.line),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: RadioGroup<String>(
                    groupValue: _paymentMethod,
                    onChanged: (value) =>
                        setState(() => _paymentMethod = value ?? 'Card'),
                    child: Column(
                      children: [
                        RadioListTile<String>(
                          value: 'Card',
                          title: const Text('Credit / debit card'),
                          secondary: const Icon(
                            Icons.credit_card,
                            size: 20,
                            color: AppColors.muted,
                          ),
                          activeColor: AppColors.accent,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                        ),
                        const Divider(height: 1),
                        RadioListTile<String>(
                          value: 'Cash',
                          title: const Text('Cash on delivery'),
                          secondary: const Icon(
                            Icons.payments_outlined,
                            size: 20,
                            color: AppColors.muted,
                          ),
                          activeColor: AppColors.accent,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_paymentMethod == 'Card') ...[
                  _paymentField(
                    controller: _cardController,
                    label: 'Card number',
                    icon: Icons.credit_card,
                    validator: _validateCard,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.creditCardNumber],
                    inputFormatters: [_CardNumberFormatter()],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _paymentField(
                          controller: _expiryController,
                          label: 'Expiry',
                          icon: Icons.calendar_month_outlined,
                          validator: _validateExpiry,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [
                            AutofillHints.creditCardExpirationDate,
                          ],
                          inputFormatters: [_ExpiryDateFormatter()],
                          hintText: 'MM/YY',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _paymentField(
                          controller: _cvvController,
                          label: 'CVV',
                          icon: Icons.lock_outline,
                          validator: (value) {
                            final digits = value ?? '';
                            return digits.length < 3
                                ? 'Enter 3 or 4 digits'
                                : null;
                          },
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [
                            AutofillHints.creditCardSecurityCode,
                          ],
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontFamily: 'Playfair',
                              fontSize: 21,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.3,
                              color: AppColors.ink,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '\$${widget.total.toStringAsFixed(2)}',
                            key: const Key('checkout-total'),
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                              color: AppColors.ink,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Taxes included · Free delivery',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 54,
                  child: FilledButton.icon(
                    key: const Key('payment-button'),
                    onPressed: _isPaying ? null : _pay,
                    icon: _isPaying
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.lock_outline_rounded, size: 18),
                    label: Text(
                      _isPaying
                          ? 'Processing...'
                          : _paymentMethod == 'Card'
                          ? 'Pay \$${widget.total.toStringAsFixed(2)}'
                          : 'Place order',
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 12,
                      color: AppColors.muted,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Secure checkout · Encrypted payment',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const Color _accent = AppColors.accent;
  static const Color _muted = AppColors.muted;
  static const List<String> _skinTypes = [
    'All',
    'Dry',
    'Oily',
    'Sensitive',
    'Combination',
  ];
  static const List<String> _categories = [
    'All',
    'Cleanser',
    'Moisturizer',
    'Serum',
    'Sunscreen',
  ];

  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _deliveryTimer;
  double _deliveryProgress = 0.0;
  final Set<Product> _wishlist = {};
  final List<String> _orderHistory = [];

  final List<Product> products = [
    Product(
      name: 'CeraVe Moisturizing Cream',
      description: 'Daily cream with ceramides and hyaluronic acid.',
      imageUrl: 'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?auto=format&fit=crop&w=600&q=85',
      price: 18.99,
      brand: 'CeraVe',
      type: 'Moisturizing Cream',
      category: 'Moisturizer',
      skinTypes: ['Dry', 'Sensitive', 'Combination'],
      ingredients: ['Ceramides', 'Hyaluronic acid'],
      size: '16 oz / 453 g',
    ),
    Product(
      name: 'SKIN1004 Madagascar Centella',
      description: 'Light calming serum for sensitive, irritated skin.',
      imageUrl: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&w=600&q=85',
      price: 21.50,
      brand: 'SKIN1004',
      type: 'Centella Ampoule',
      category: 'Serum',
      skinTypes: ['Sensitive', 'Combination', 'Oily'],
      ingredients: ['Centella asiatica', 'Glycerin'],
      size: '55 ml',
    ),
    Product(
      name: 'CeraVe Hydrating Cleanser',
      description: 'Gentle foaming cleanser that preserves the skin barrier.',
      imageUrl: 'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?auto=format&fit=crop&w=600&q=85',
      price: 15.99,
      brand: 'CeraVe',
      type: 'Hydrating Cleanser',
      category: 'Cleanser',
      skinTypes: ['Dry', 'Sensitive', 'Combination'],
      ingredients: ['Ceramides', 'Hyaluronic acid'],
      size: '12 oz / 355 ml',
    ),
    Product(
      name: 'Glow Recipe Serum',
      description: 'Brightening watermelon serum for hydrated, glowing skin.',
      imageUrl: 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=600&q=85',
      price: 32.00,
      brand: 'Glow Recipe',
      type: 'Watermelon Glow Serum',
      category: 'Serum',
      skinTypes: ['Dry', 'Combination', 'Oily'],
      ingredients: ['Niacinamide', 'Hyaluronic acid'],
      size: '30 ml',
    ),
    Product(
      name: 'COSRX Snail Essence',
      description: 'Repairing essence for smoother, more hydrated skin.',
      imageUrl: 'https://images.unsplash.com/photo-1612817288484-6f916006741a?auto=format&fit=crop&w=600&q=85',
      price: 24.00,
      brand: 'COSRX',
      type: 'Advanced Snail Essence',
      category: 'Serum',
      skinTypes: ['Dry', 'Sensitive', 'Combination'],
      ingredients: ['Snail mucin', 'Allantoin'],
      size: '100 ml',
    ),
    Product(
      name: 'The Ordinary Niacinamide',
      description: '10% niacinamide and zinc serum for visible pores.',
      imageUrl: 'https://images.unsplash.com/photo-1608248597279-f99d160bfcbc?auto=format&fit=crop&w=600&q=85',
      price: 12.50,
      brand: 'The Ordinary',
      type: 'Niacinamide 10% + Zinc 1%',
      category: 'Serum',
      skinTypes: ['Oily', 'Combination'],
      ingredients: ['Niacinamide', 'Zinc'],
      size: '30 ml',
    ),
    Product(
      name: 'Laneige Lip Sleeping Mask',
      description: 'Overnight moisture mask for soft, nourished lips.',
      imageUrl: 'https://images.unsplash.com/photo-1598440947619-2c35fc9aa908?auto=format&fit=crop&w=600&q=85',
      price: 26.00,
      brand: 'Laneige',
      type: 'Lip Sleeping Mask',
      category: 'Moisturizer',
      skinTypes: ['Dry', 'Sensitive'],
      ingredients: ['Shea butter', 'Vitamin C'],
      size: '20 g',
    ),
    Product(
      name: 'Beauty of Joseon Sunscreen',
      description: 'Lightweight SPF 50+ daily protection with rice extract.',
      imageUrl: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?auto=format&fit=crop&w=600&q=85',
      price: 19.50,
      brand: 'Beauty of Joseon',
      type: 'Relief Sun SPF 50+',
      category: 'Sunscreen',
      skinTypes: ['Dry', 'Oily', 'Sensitive', 'Combination'],
      ingredients: ['Rice extract', 'Probiotics'],
      size: '50 ml',
    ),
  ];

  late List<Product> filteredProducts;
  String searchQuery = '';
  String selectedSkinType = 'All';
  String selectedCategory = 'All';
  int selectedIndex = 0;
  final Map<Product, int> cart = {};
  String profileName = 'Maya';
  String? savedAddress;
  String? latestCustomerName;
  String? latestDeliveryAddress;
  bool hasActiveDelivery = false;

  @override
  void initState() {
    super.initState();
    filteredProducts = products;
  }

  @override
  void dispose() {
    _deliveryTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void onItemTapped(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      selectedIndex = index;
    });
  }

  void updateSearchQuery(String newQuery) {
    setState(() {
      searchQuery = newQuery;
      _refreshProducts();
    });
  }

  void _refreshProducts() {
    filteredProducts = products.where((product) {
      final matchesSearch =
          product.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          product.brand.toLowerCase().contains(searchQuery.toLowerCase()) ||
          product.type.toLowerCase().contains(searchQuery.toLowerCase()) ||
          product.ingredients.any(
            (ingredient) =>
                ingredient.toLowerCase().contains(searchQuery.toLowerCase()),
          );
      final matchesSkin =
          selectedSkinType == 'All' ||
          product.skinTypes.contains(selectedSkinType);
      final matchesCategory =
          selectedCategory == 'All' || product.category == selectedCategory;
      return matchesSearch && matchesSkin && matchesCategory;
    }).toList();
  }

  void _setSkinType(String value) {
    setState(() {
      selectedSkinType = value;
      _refreshProducts();
    });
  }

  void _setCategory(String value) {
    setState(() {
      selectedCategory = value;
      _refreshProducts();
    });
  }

  void addToCart(Product product) {
    setState(() {
      cart.update(product, (quantity) => quantity + 1, ifAbsent: () => 1);
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Added to cart'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => changeCartQuantity(product, -1),
          ),
        ),
      );
  }

  void changeCartQuantity(Product product, int change) {
    setState(() {
      final quantity = (cart[product] ?? 0) + change;
      if (quantity <= 0) {
        cart.remove(product);
      } else {
        cart[product] = quantity;
      }
    });
  }

  double get cartTotal {
    return cart.entries.fold(
      0,
      (total, entry) => total + entry.key.price * entry.value,
    );
  }

  void openCheckout() {
    FocusManager.instance.primaryFocus?.unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => CheckoutScreen(
          cart: Map<Product, int>.from(cart),
          total: cartTotal,
          onPaymentSuccess: (name, address) {
            final itemCount = cart.values.fold<int>(
              0,
              (total, quantity) => total + quantity,
            );
            final orderSummary =
                '$itemCount items · \$${cartTotal.toStringAsFixed(2)}';
            setState(() {
              cart.clear();
              latestCustomerName = name;
              latestDeliveryAddress = address;
              savedAddress = address;
              _orderHistory.insert(0, orderSummary);
              hasActiveDelivery = true;
              _deliveryProgress = 0.0;
              selectedIndex = 3;
            });
            _deliveryTimer?.cancel();
            _deliveryTimer = Timer.periodic(const Duration(seconds: 2), (_) {
              if (!mounted) return;
              setState(() {
                _deliveryProgress = (_deliveryProgress + 0.08).clamp(0.0, 1.0);
                if (_deliveryProgress >= 1.0) {
                  _deliveryTimer?.cancel();
                }
              });
            });
          },
        ),
      ),
    );
  }

  void addProduct({Product? editing}) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final formKey = GlobalKey<FormState>();
        final nameController = TextEditingController(text: editing?.name);
        final descriptionController = TextEditingController(
          text: editing?.description,
        );
        final imageController = TextEditingController(text: editing?.imageUrl);
        final priceController = TextEditingController(
          text: editing?.price.toStringAsFixed(2),
        );

        return AlertDialog(
          title: Text(editing == null ? 'Add a new product' : 'Edit product'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Product name',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Required'
                        : null,
                  ),
                  TextFormField(
                    controller: descriptionController,
                    decoration: const InputDecoration(labelText: 'Description'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Required'
                        : null,
                  ),
                  TextFormField(
                    controller: imageController,
                    decoration: const InputDecoration(
                      labelText: 'Image URL',
                      hintText: 'https://...',
                    ),
                  ),
                  TextFormField(
                    controller: priceController,
                    decoration: const InputDecoration(
                      labelText: 'Price',
                      prefixText: '\$',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      final price = double.tryParse(value ?? '');
                      if (price == null || price <= 0) {
                        return 'Enter a valid price';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                setState(() {
                  if (editing == null) {
                    products.add(
                      Product(
                        name: nameController.text.trim(),
                        description: descriptionController.text.trim(),
                        imageUrl: imageController.text.trim(),
                        price: double.parse(priceController.text.trim()),
                        brand: 'GlowCare',
                        type: nameController.text.trim(),
                        category: 'Serum',
                        skinTypes: const ['Dry', 'Oily', 'Sensitive'],
                        ingredients: const ['Botanical extracts'],
                        size: '30 ml',
                      ),
                    );
                  } else {
                    final index = products.indexOf(editing);
                    products[index] = Product(
                      name: nameController.text.trim(),
                      description: descriptionController.text.trim(),
                      imageUrl: imageController.text.trim(),
                      price: double.parse(priceController.text.trim()),
                      brand: editing.brand,
                      type: editing.type,
                      category: editing.category,
                      skinTypes: editing.skinTypes,
                      ingredients: editing.ingredients,
                      size: editing.size,
                      rating: editing.rating,
                    );
                  }
                  _refreshProducts();
                });
                Navigator.pop(dialogContext);
              },
              child: Text(editing == null ? 'Add product' : 'Save changes'),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteProduct(Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete product?'),
        content: Text('${product.name} will be removed from the store.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC62828),
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        products.remove(product);
        cart.remove(product);
        _wishlist.remove(product);
        _refreshProducts();
      });
    }
  }

  void _showProductAdminMenu(Product product) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit product'),
              onTap: () {
                Navigator.pop(sheetContext);
                addProduct(editing: product);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: _accent),
              title: const Text('Delete product'),
              onTap: () {
                Navigator.pop(sheetContext);
                deleteProduct(product);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openProduct(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => ProductDetailScreen(
          product: product,
          onAdd: () {
            Navigator.of(context).pop();
            addToCart(product);
          },
        ),
      ),
    );
  }

  Widget buildProductCard(Product product, {double? imageHeight}) {
    final compactPhone = MediaQuery.sizeOf(context).width < 360;
    final resolvedImageHeight = imageHeight ?? (compactPhone ? 104 : 120);
    final imageColor = product.brand.hashCode.isEven
        ? const Color(0xFFF4E8E2)
        : const Color(0xFFF8E7EC);
    return GestureDetector(
      onLongPress: () => _showProductAdminMenu(product),
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: resolvedImageHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  InkWell(
                    onTap: () => _openProduct(product),
                    child: product.imageUrl.trim().isEmpty
                        ? _productImagePlaceholder(product, imageColor)
                        : Image.network(
                            product.imageUrl,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return _productImagePlaceholder(
                                product,
                                imageColor,
                              );
                            },
                            errorBuilder: (_, _, _) =>
                                _productImagePlaceholder(product, imageColor),
                          ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.94),
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: _wishlist.contains(product)
                            ? 'Remove ${product.name} from wishlist'
                            : 'Add ${product.name} to wishlist',
                        onPressed: () {
                          setState(() {
                            if (!_wishlist.add(product)) {
                              _wishlist.remove(product);
                            }
                          });
                        },
                        icon: Icon(
                          _wishlist.contains(product)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 20,
                          color: _accent,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: IconButton(
                      tooltip: 'Add ${product.name} to cart',
                      onPressed: () => addToCart(product),
                      icon: const Icon(Icons.shopping_bag_outlined, size: 17),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(40, 40),
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: const CircleBorder(),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 9, 12, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.brand.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        color: AppColors.muted,
                        fontSize: 9.5,
                        letterSpacing: 1.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: InkWell(
                        onTap: () => _openProduct(product),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            product.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppType.cardTitle,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 13,
                          color: Color(0xFFD9A24A),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            product.rating.toStringAsFixed(1),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.muted,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: AppType.price,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productImagePlaceholder(Product product, Color color) {
    return Container(
      color: color,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF8FA),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                product.brand.isEmpty ? 'G' : product.brand[0].toUpperCase(),
                style: const TextStyle(
                  fontFamily: 'Playfair',
                  color: AppColors.deep,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              product.brand.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Manrope',
                color: Color(0xFF9A6578),
                fontSize: 9,
                letterSpacing: 0.8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTracking() {
    if (!hasActiveDelivery) {
      return SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Landscape phones have very little vertical room, so the empty
            // state gets compact spacing and can scroll if it still does not fit.
            final compact = constraints.maxHeight < 430;
            return SingleChildScrollView(
              padding: EdgeInsets.all(compact ? 20 : 32),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - (compact ? 40 : 64),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 430),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: compact ? 80 : 120,
                          height: compact ? 80 : 120,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFCE4EC), Color(0xFFFFF1F5)],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accent.withValues(alpha: 0.12),
                                blurRadius: 24,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.location_on_rounded,
                            size: compact ? 40 : 58,
                            color: AppColors.accent,
                          ),
                        ),
                        SizedBox(height: compact ? 12 : 24),
                        Text(
                          'No active delivery',
                          style: TextStyle(
                            fontFamily: 'Playfair',
                            fontSize: compact ? 22 : 26,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.4,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Place an order and your live route will appear here.',
                          textAlign: TextAlign.center,
                          style: AppType.bodySmall,
                        ),
                        SizedBox(height: compact ? 4 : 12),
                        TextButton(
                          onPressed: () => onItemTapped(2),
                          child: const Text('View my orders'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    const store = LatLng(11.5721, 104.9228);
    const destination = LatLng(11.5437, 104.9289);
    final courier = LatLng(
      store.latitude +
          (destination.latitude - store.latitude) * _deliveryProgress,
      store.longitude +
          (destination.longitude - store.longitude) * _deliveryProgress,
    );

    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: const MapOptions(
            initialCenter: LatLng(11.5590, 104.9258),
            initialZoom: 13,
            minZoom: 4,
            maxZoom: 19,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.flutter_application_1',
              maxNativeZoom: 19,
            ),
            RichAttributionWidget(
              attributions: [
                TextSourceAttribution(
                  '© OpenStreetMap contributors',
                  onTap: () async {
                    final uri = Uri.parse(
                      'https://www.openstreetmap.org/copyright',
                    );
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  },
                ),
              ],
            ),
            PolylineLayer(
              polylines: [
                Polyline(
                  points: const [store, destination],
                  color: AppColors.accent,
                  strokeWidth: 5,
                ),
              ],
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: store,
                  width: 48,
                  height: 48,
                  child: const CircleAvatar(
                    backgroundColor: AppColors.accent,
                    child: Icon(Icons.store, color: Colors.white),
                  ),
                ),
                Marker(
                  point: courier,
                  width: 58,
                  height: 58,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const CircleAvatar(
                      backgroundColor: Color(0xFF16A34A),
                      child: Icon(
                        Icons.delivery_dining,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  ),
                ),
                Marker(
                  point: destination,
                  width: 48,
                  height: 48,
                  child: const CircleAvatar(
                    backgroundColor: Color(0xFF7E57C2),
                    child: Icon(Icons.home, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: MediaQuery.paddingOf(context).top + 20,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.92),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            minimum: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.line),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.ink.withValues(alpha: 0.08),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: AppColors.accentSoft,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.schedule_rounded,
                            size: 17,
                            color: AppColors.accent,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'GLOWCARE · PHNOM PENH',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 9,
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.muted,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _deliveryProgress >= 1
                                    ? 'Delivered'
                                    : 'Arriving in ${((1 - _deliveryProgress) * 30).ceil()} min',
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Material(
                  color: AppColors.surface,
                  shape: CircleBorder(
                    side: const BorderSide(color: AppColors.line),
                  ),
                  elevation: 0,
                  child: IconButton(
                    tooltip: 'Center route',
                    onPressed: () {
                      _mapController.fitCamera(
                        CameraFit.coordinates(
                          coordinates: const [store, destination],
                          padding: const EdgeInsets.all(70),
                        ),
                      );
                    },
                    icon: const Icon(Icons.my_location_rounded, size: 19),
                  ),
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: const BorderSide(color: AppColors.line),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AppColors.accentSoft,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.delivery_dining_rounded,
                              color: AppColors.accent,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _deliveryProgress >= 1
                                      ? 'Delivered'
                                      : 'Courier is nearby',
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  latestCustomerName ?? 'Customer',
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Call courier',
                            onPressed: () async {
                              final uri = Uri(
                                scheme: 'tel',
                                path: '0901234567',
                              );
                              await launchUrl(uri);
                            },
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.accentSoft,
                              foregroundColor: AppColors.accent,
                              minimumSize: const Size(38, 38),
                            ),
                            icon: const Icon(Icons.phone_outlined, size: 18),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: _deliveryProgress,
                          minHeight: 6,
                          backgroundColor: AppColors.accentSoft,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 16,
                            color: AppColors.accent,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              latestDeliveryAddress ?? 'Delivery address',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.4,
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '© OpenStreetMap',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 8.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildHome() {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColors.deep,
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          'G',
                          style: TextStyle(
                            fontFamily: 'Playfair',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text('GLOWCARE', style: AppType.eyebrow),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Wishlist',
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _wishlist.isEmpty
                                    ? 'Your wishlist is empty'
                                    : '${_wishlist.length} saved favourites',
                              ),
                            ),
                          );
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.ink,
                          side: const BorderSide(color: AppColors.line),
                          minimumSize: const Size(42, 42),
                        ),
                        icon: Icon(
                          _wishlist.isEmpty
                              ? Icons.favorite_border
                              : Icons.favorite,
                          size: 19,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Good morning, $profileName',
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text('Your glow starts here.', style: AppType.hero),
                  const SizedBox(height: 22),
                  TextField(
                    controller: _searchController,
                    onChanged: updateSearchQuery,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => FocusScope.of(context).unfocus(),
                    style: AppType.body,
                    decoration: InputDecoration(
                      hintText: 'Search products, brands, ingredients',
                      prefixIcon: const Icon(Icons.search, size: 22),
                      suffixIcon: searchQuery.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchController.clear();
                                updateSearchQuery('');
                              },
                              icon: const Icon(Icons.close, size: 19),
                            ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(color: AppColors.line),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(color: AppColors.line),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(
                          color: AppColors.accent,
                          width: 1.4,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => RoutineBuilderScreen(
                          products: products,
                          onAdd: addToCart,
                        ),
                      ),
                    ),
                    child: Ink(
                      padding: const EdgeInsets.fromLTRB(20, 20, 18, 20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF372330), Color(0xFF5A3447)],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'A LITTLE RITUAL, A LOT OF CARE',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    color: Color(0xFFEACBD7),
                                    fontSize: 9.5,
                                    letterSpacing: 1.7,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 9),
                                Text(
                                  'Build my routine',
                                  style: TextStyle(
                                    fontFamily: 'Playfair',
                                    color: Colors.white,
                                    fontSize: 27,
                                    height: 1.1,
                                    letterSpacing: -0.4,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Made for your skin, and your day.',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    color: Color(0xFFE9D3DD),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 46,
                            height: 46,
                            decoration: const BoxDecoration(
                              color: AppColors.surface,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColors.deep,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text('SHOP BY CATEGORY', style: AppType.eyebrow),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        final selected = selectedCategory == category;
                        return ChoiceChip(
                          label: Text(category),
                          selected: selected,
                          onSelected: (_) => _setCategory(category),
                          selectedColor: AppColors.deep,
                          backgroundColor: AppColors.surface,
                          side: BorderSide(
                            color: selected ? AppColors.deep : AppColors.line,
                          ),
                          shape: const StadiumBorder(),
                          labelStyle: TextStyle(
                            fontFamily: 'Manrope',
                            color: selected ? Colors.white : AppColors.muted,
                            fontSize: 12,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w600,
                          ),
                          showCheckmark: false,
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 7),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          selectedSkinType == 'All'
                              ? 'Best sellers'
                              : 'For $selectedSkinType skin',
                          style: AppType.sectionTitle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${filteredProducts.length} products',
                        style: AppType.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
          if (filteredProducts.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.search_off,
                      size: 42,
                      color: Color(0xFFC9B9BF),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'No products found',
                      style: TextStyle(color: _muted, fontSize: 15),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          selectedSkinType = 'All';
                          selectedCategory = 'All';
                          searchQuery = '';
                          _searchController.clear();
                          _refreshProducts();
                        });
                      },
                      child: const Text('Clear filters'),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverLayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.crossAxisExtent >= 1100
                    ? 4
                    : constraints.crossAxisExtent >= 520
                    ? 3
                    : 2;
                final tileWidth =
                    (constraints.crossAxisExtent - 32 - 14 * (columns - 1)) /
                    columns;
                final imageHeight = (tileWidth * 0.68)
                    .clamp(96.0, 168.0)
                    .toDouble();
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      mainAxisExtent: imageHeight + 116,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => buildProductCard(
                        filteredProducts[index],
                        imageHeight: imageHeight,
                      ),
                      childCount: filteredProducts.length,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget buildCart() {
    if (cart.isEmpty) {
      return SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // On short landscape screens the empty state needs to scroll
            // instead of overflowing below the navigation bar.
            final compact = constraints.maxHeight < 430;
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
              children: [
                const Text(
                  'A LITTLE SELF-CARE, BAGGED',
                  style: AppType.eyebrow,
                ),
                const SizedBox(height: 8),
                const Text('Your bag', style: AppType.pageTitle),
                SizedBox(height: compact ? 20 : 56),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: compact ? 80 : 96,
                        height: compact ? 80 : 96,
                        decoration: const BoxDecoration(
                          color: AppColors.accentSoft,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.shopping_bag_outlined,
                          size: compact ? 34 : 40,
                          color: AppColors.accent,
                        ),
                      ),
                      SizedBox(height: compact ? 14 : 20),
                      const Text(
                        'Your bag is empty',
                        style: TextStyle(
                          fontFamily: 'Playfair',
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.4,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Your next skincare favourite is waiting to be found.',
                        textAlign: TextAlign.center,
                        style: AppType.bodySmall,
                      ),
                      SizedBox(height: compact ? 14 : 20),
                      FilledButton.icon(
                        onPressed: () => onItemTapped(0),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        label: const Text('Start shopping'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
    }

    final itemCount = cart.values.fold<int>(
      0,
      (total, quantity) => total + quantity,
    );
    final totalLabel = '\$${cartTotal.toStringAsFixed(2)}';

    Widget summaryRow(String label, String value, {Color? valueColor}) {
      return Row(
        children: [
          Text(label, style: AppType.bodySmall),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppColors.ink,
            ),
          ),
        ],
      );
    }

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          const Text('A LITTLE SELF-CARE, BAGGED', style: AppType.eyebrow),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: Text(
                  'Your bag',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.pageTitle,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: AppColors.line),
                ),
                child: Text(
                  '$itemCount ${itemCount == 1 ? 'item' : 'items'}',
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    color: AppColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.line),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: AppColors.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_shipping_outlined,
                    size: 18,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Delivery is on us',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Every order ships free, always.',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...cart.entries.map((entry) {
            final product = entry.key;
            final quantity = entry.value;
            final compactPhone = MediaQuery.sizeOf(context).width < 360;
            return Container(
              key: ValueKey(product.name),
              margin: const EdgeInsets.only(bottom: 10),
              padding: EdgeInsets.all(compactPhone ? 10 : 12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.line),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: SizedBox(
                      width: compactPhone ? 64 : 76,
                      height: compactPhone ? 82 : 94,
                      child: product.imageUrl.trim().isEmpty
                          ? _productImagePlaceholder(
                              product,
                              AppColors.accentSoft,
                            )
                          : Image.network(
                              product.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  _productImagePlaceholder(
                                    product,
                                    AppColors.accentSoft,
                                  ),
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            color: AppColors.ink,
                            fontSize: 14.5,
                            height: 1.3,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.15,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${product.category} · ${product.size}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            color: AppColors.muted,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFF9F2F4),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () =>
                                        changeCartQuantity(product, -1),
                                    icon: const Icon(
                                      Icons.remove_rounded,
                                      size: 16,
                                    ),
                                    tooltip: 'Decrease quantity',
                                    style: IconButton.styleFrom(
                                      foregroundColor: AppColors.ink,
                                      minimumSize: const Size(32, 32),
                                      padding: EdgeInsets.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 26,
                                    child: Text(
                                      '$quantity',
                                      textAlign: TextAlign.center,
                                      key: Key('cart-quantity-${product.name}'),
                                      style: const TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        changeCartQuantity(product, 1),
                                    icon: const Icon(
                                      Icons.add_rounded,
                                      size: 16,
                                    ),
                                    tooltip: 'Increase quantity',
                                    style: IconButton.styleFrom(
                                      foregroundColor: AppColors.ink,
                                      minimumSize: const Size(32, 32),
                                      padding: EdgeInsets.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '\$${(product.price * quantity).toStringAsFixed(2)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                color: AppColors.ink,
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                summaryRow('Subtotal', totalLabel),
                const SizedBox(height: 9),
                summaryRow('Delivery', 'Free', valueColor: AppColors.accent),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(),
                ),
                Row(
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        fontFamily: 'Playfair',
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.3,
                        color: AppColors.ink,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      totalLabel,
                      key: const Key('cart-total'),
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton.icon(
              onPressed: openCheckout,
              icon: const Icon(Icons.lock_outline_rounded, size: 18),
              label: const Text('Checkout & Pay'),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Secure checkout · Free delivery',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildProfile() {
    final initial = profileName.trim().isEmpty
        ? 'G'
        : profileName.trim()[0].toUpperCase();

    Widget tileIcon(IconData icon) {
      return Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.accentSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 18, color: AppColors.accent),
      );
    }

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Center(
            child: Container(
              width: 88,
              height: 88,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFBEFF2), Color(0xFFF6DDE5)],
                ),
                shape: BoxShape.circle,
              ),
              child: Text(
                initial,
                style: const TextStyle(
                  fontFamily: 'Playfair',
                  fontSize: 38,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deep,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            profileName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Playfair',
              fontSize: 28,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'GLOWCARE MEMBER',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.7,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: TextButton.icon(
              onPressed: _editProfileName,
              icon: const Icon(Icons.edit_outlined, size: 14),
              label: const Text('Edit name'),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: tileIcon(Icons.tune_rounded),
                  title: const Text('Skin type'),
                  subtitle: Text(
                    selectedSkinType == 'All'
                        ? 'All skin types'
                        : selectedSkinType,
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                  onTap: _editSkinType,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: tileIcon(Icons.local_shipping_outlined),
                  title: const Text('Track delivery'),
                  subtitle: const Text('Follow your order in real time'),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                  onTap: () => onItemTapped(3),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: tileIcon(Icons.location_on_outlined),
                  title: const Text('Delivery address'),
                  subtitle: Text(
                    savedAddress ?? 'Add your delivery address',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                  onTap: _editDeliveryAddress,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: Text('My orders', style: AppType.sectionTitle),
              ),
              if (_orderHistory.isNotEmpty)
                Text('${_orderHistory.length} total', style: AppType.bodySmall),
            ],
          ),
          const SizedBox(height: 10),
          if (_orderHistory.isEmpty)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.line),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.receipt_long_outlined,
                      size: 18,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'No orders yet. Your order history will appear here.',
                      style: AppType.bodySmall,
                    ),
                  ),
                ],
              ),
            )
          else
            ..._orderHistory.map(
              (order) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: AppColors.accentSoft,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.receipt_long_outlined,
                        size: 18,
                        color: AppColors.accent,
                      ),
                    ),
                    title: Text(order),
                    subtitle: const Text('Order placed successfully'),
                    trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _editSkinType() async {
    final selected = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Choose your skin type'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _skinTypes
              .map(
                (skinType) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    selectedSkinType == skinType
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: selectedSkinType == skinType ? _accent : _muted,
                  ),
                  title: Text(skinType == 'All' ? 'All skin types' : skinType),
                  onTap: () => Navigator.pop(dialogContext, skinType),
                ),
              )
              .toList(),
        ),
      ),
    );
    if (selected != null) {
      _setSkinType(selected);
    }
  }

  Future<void> _editProfileName() async {
    final controller = TextEditingController(text: profileName);
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit your name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Your name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      setState(() => profileName = result);
    }
    controller.dispose();
  }

  Future<void> _editDeliveryAddress() async {
    final controller = TextEditingController(text: savedAddress ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delivery address'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 2,
          decoration: const InputDecoration(hintText: 'Street, district, city'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Save address'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      setState(() => savedAddress = result);
    }
    controller.dispose();
  }

  String get appBarTitle {
    switch (selectedIndex) {
      case 1:
        return 'My Cart';
      case 2:
        return 'Profile';
      case 3:
        return 'Track Delivery';
      default:
        return 'GlowCare';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTracking = selectedIndex == 3;
    final widgetOptions = <Widget>[
      buildHome(),
      buildCart(),
      buildProfile(),
      buildTracking(),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.canvas,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
      child: Scaffold(
        extendBodyBehindAppBar: isTracking,
        appBar: isTracking
            ? null
            : selectedIndex == 0 || selectedIndex == 1
            ? null
            : AppBar(title: Text(appBarTitle), centerTitle: false),
        body: widgetOptions.elementAt(selectedIndex),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onItemTapped,
            backgroundColor: Colors.transparent,
            elevation: 0,
            height: 64,
            indicatorColor: AppColors.accentSoft,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: cart.isNotEmpty,
                  label: Text('${cart.values.fold<int>(0, (a, b) => a + b)}'),
                  child: const Icon(Icons.shopping_bag_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: cart.isNotEmpty,
                  label: Text('${cart.values.fold<int>(0, (a, b) => a + b)}'),
                  child: const Icon(Icons.shopping_bag_rounded),
                ),
                label: 'Cart',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
              const NavigationDestination(
                icon: Icon(Icons.local_shipping_outlined),
                selectedIcon: Icon(Icons.local_shipping_rounded),
                label: 'Tracking',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.onAdd,
  });

  final Product product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final background = product.brand.hashCode.isEven
        ? const Color(0xFFF4E8E2)
        : const Color(0xFFF8E7EC);
    return Scaffold(
      appBar: AppBar(title: Text(product.brand)),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: SizedBox(
                height: (MediaQuery.sizeOf(context).width * 0.72)
                    .clamp(210.0, 340.0)
                    .toDouble(),
                child: product.imageUrl.trim().isEmpty
                    ? _detailPlaceholder(background)
                    : Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            _detailPlaceholder(background),
                      ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              product.brand.toUpperCase(),
              style: const TextStyle(
                fontFamily: 'Manrope',
                color: AppColors.muted,
                fontSize: 9.5,
                letterSpacing: 1.7,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              product.type,
              style: const TextStyle(
                fontFamily: 'Playfair',
                color: AppColors.ink,
                fontSize: 30,
                height: 1.15,
                letterSpacing: -0.6,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFD9A24A),
                  size: 17,
                ),
                const SizedBox(width: 4),
                Text(
                  '${product.rating.toStringAsFixed(1)}  ·  128 reviews',
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              product.description,
              style: const TextStyle(
                fontFamily: 'Manrope',
                color: Color(0xFF6C5B62),
                height: 1.65,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            const Text('KEY INGREDIENTS', style: AppType.eyebrow),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: product.ingredients
                  .map(
                    (ingredient) => Chip(
                      label: Text(ingredient),
                      backgroundColor: AppColors.accentSoft,
                      side: BorderSide.none,
                      shape: const StadiumBorder(),
                      labelStyle: const TextStyle(
                        fontFamily: 'Manrope',
                        color: AppColors.deep,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.line),
              ),
              child: Column(
                children: [
                  _detailRow(
                    Icons.face_retouching_natural,
                    'Skin types',
                    product.skinTypes.join(' · '),
                  ),
                  const Divider(height: 1),
                  _detailRow(Icons.scale_outlined, 'Size', product.size),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: FilledButton(
                onPressed: onAdd,
                child: Row(
                  children: [
                    const Icon(Icons.shopping_bag_outlined, size: 18),
                    const SizedBox(width: 8),
                    const Text('Add to bag'),
                    const Spacer(),
                    Text('\$${product.price.toStringAsFixed(2)}'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailPlaceholder(Color background) {
    return Container(
      color: background,
      child: Center(
        child: Icon(
          Icons.spa_outlined,
          size: 88,
          color: const Color(0xFF9A6578).withValues(alpha: 0.75),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.accent),
          const SizedBox(width: 10),
          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.muted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 13,
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RoutineBuilderScreen extends StatefulWidget {
  const RoutineBuilderScreen({
    super.key,
    required this.products,
    required this.onAdd,
  });

  final List<Product> products;
  final ValueChanged<Product> onAdd;

  @override
  State<RoutineBuilderScreen> createState() => _RoutineBuilderScreenState();
}

class _RoutineBuilderScreenState extends State<RoutineBuilderScreen> {
  final Map<String, Product?> _routine = {
    'AM · Cleanser': null,
    'AM · Serum': null,
    'AM · Moisturizer': null,
    'AM · SPF': null,
    'PM · Cleanser': null,
    'PM · Serum': null,
    'PM · Moisturizer': null,
  };

  String _categoryFor(String step) {
    if (step.endsWith('Cleanser')) return 'Cleanser';
    if (step.endsWith('Serum')) return 'Serum';
    if (step.endsWith('Moisturizer')) return 'Moisturizer';
    return 'Sunscreen';
  }

  Future<void> _chooseProduct(String step) async {
    final category = _categoryFor(step);
    final options = widget.products
        .where((product) => product.category == category)
        .toList();
    final selected = await showModalBottomSheet<Product>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ADD TO YOUR RITUAL', style: AppType.eyebrow),
                  const SizedBox(height: 6),
                  Text(
                    'Choose $category',
                    style: const TextStyle(
                      fontFamily: 'Playfair',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.4,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
            ...options.map(
              (product) => ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                leading: Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: AppColors.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.spa_outlined,
                    color: AppColors.accent,
                    size: 18,
                  ),
                ),
                title: Text(product.type),
                subtitle: Text(product.brand),
                trailing: Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                onTap: () => Navigator.pop(context, product),
              ),
            ),
          ],
        ),
      ),
    );
    if (selected != null) {
      setState(() => _routine[step] = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final morning = _routine.keys
        .where((step) => step.startsWith('AM'))
        .toList();
    final evening = _routine.keys
        .where((step) => step.startsWith('PM'))
        .toList();
    final selectedProducts = _routine.values.whereType<Product>().toSet();
    return Scaffold(
      appBar: AppBar(title: const Text('My skincare routine')),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.accentSoft, Color(0xFFFFF8F4)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_awesome_outlined,
                      size: 18,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your ritual, simplified',
                          style: TextStyle(
                            fontFamily: 'Playfair',
                            fontSize: 21,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                            color: AppColors.ink,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Add a product to each step and make it yours.',
                          style: AppType.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            _buildRoutineSection(
              'Morning routine',
              morning,
              Icons.wb_sunny_outlined,
            ),
            const SizedBox(height: 22),
            _buildRoutineSection(
              'Evening routine',
              evening,
              Icons.nightlight_outlined,
            ),
            const SizedBox(height: 26),
            Row(
              children: [
                const Text('YOUR SELECTION', style: AppType.eyebrow),
                const Spacer(),
                Text(
                  '${selectedProducts.length} of ${_routine.length} steps',
                  style: AppType.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 54,
              child: FilledButton.icon(
                onPressed: selectedProducts.isEmpty
                    ? null
                    : () {
                        for (final product in selectedProducts) {
                          widget.onAdd(product);
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${selectedProducts.length} routine products added to your bag',
                            ),
                          ),
                        );
                      },
                icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                label: Text(
                  selectedProducts.isEmpty
                      ? 'Select products to continue'
                      : 'Add routine to bag',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoutineSection(String title, List<String> steps, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 17, color: AppColors.accent),
            const SizedBox(width: 8),
            Text(title, style: AppType.sectionTitle),
          ],
        ),
        const SizedBox(height: 10),
        ...steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;
          final product = _routine[step];
          final stepLabel = step.split(' · ').last;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              margin: EdgeInsets.zero,
              color: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: AppColors.line),
              ),
              child: ListTile(
                leading: Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 11,
                      color: AppColors.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                title: Text(
                  product?.type ?? stepLabel,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                subtitle: Text(
                  product?.brand ??
                      (stepLabel == 'SPF'
                          ? 'Choose an SPF'
                          : 'Choose a ${stepLabel.toLowerCase()}'),
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
                trailing: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: product == null
                        ? AppColors.accentSoft
                        : const Color(0xFFE8F4EC),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    product == null ? Icons.add_rounded : Icons.check_rounded,
                    size: 16,
                    color: product == null
                        ? AppColors.accent
                        : const Color(0xFF2F7D5B),
                  ),
                ),
                onTap: () => _chooseProduct(step),
              ),
            ),
          );
        }),
      ],
    );
  }
}
