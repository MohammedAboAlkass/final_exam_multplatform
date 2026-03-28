import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/booking_model.dart';
import '../../widgets/settings_popup.dart';
import 'bookings_controller.dart';

abstract final class BookingsDesignStrings {
  static const String appBarTitle = 'Booking';
  static const String yourCart = 'Your Cart';
  static const String itemsAdded = 'Items added';
  static const String setCode = 'Set code';
  static const String check = 'Check';
  static const String totalOrderValue = 'Total Order Value';
  static const String currencySr = 'SR';
  static const String emptyBookings = 'No bookings yet';
  static const String settingsTooltip = 'Settings';
  static const String editBooking = 'Edit booking';
  static const String hallName = 'Hall name';
  static const String category = 'Category';
  static const String location = 'Location';
  static const String price = 'Price';
  static const String close = 'Close';
  static const String save = 'Save';
}

class BookingsView extends GetView<BookingsController> {
  const BookingsView({super.key});

  static const Color _appBarBlue = Color(0xFF1A237E);
  static const Color _cartBarDark = Color(0xFF212121);
  static const Color _categoryGold = Color(0xFFD4A017);
  static const Color _pricePill = Color(0xFF1A1A1A);

  void _openEdit(BookingModel b) {
    final nameC = TextEditingController(text: b.hallName);
    final priceC = TextEditingController(text: b.price.toStringAsFixed(0));
    final locationC = TextEditingController(text: b.locationText);
    final categoryC = TextEditingController(text: b.categoryLabel);
    Get.dialog<void>(
      AlertDialog(
        title: const Text(BookingsDesignStrings.editBooking),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameC,
                decoration: const InputDecoration(
                  labelText: BookingsDesignStrings.hallName,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: categoryC,
                decoration: const InputDecoration(
                  labelText: BookingsDesignStrings.category,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: locationC,
                decoration: const InputDecoration(
                  labelText: BookingsDesignStrings.location,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceC,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: BookingsDesignStrings.price,
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text(BookingsDesignStrings.close),
          ),
          FilledButton(
            onPressed: () {
              final p = double.tryParse(
                priceC.text.trim().replaceAll(',', '.'),
              );
              controller.updateBooking(
                BookingModel(
                  id: b.id,
                  hallId: b.hallId,
                  hallName: nameC.text.trim().isEmpty
                      ? b.hallName
                      : nameC.text.trim(),
                  imageUrl: b.imageUrl,
                  rating: b.rating,
                  price: p ?? b.price,
                  showInMyBookings: b.showInMyBookings,
                  categoryLabel: categoryC.text.trim().isEmpty
                      ? b.categoryLabel
                      : categoryC.text.trim(),
                  locationText: locationC.text.trim(),
                ),
              );
              Get.back();
            },
            child: const Text(BookingsDesignStrings.save),
          ),
        ],
      ),
    );
  }

  Widget _actionIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color iconColor,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
      ),
    );
  }

  Widget _bookingCard(BuildContext context, BookingModel b) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(12),
      color: Theme.of(context).colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 100,
                  child: Image.network(
                    b.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => ColoredBox(
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.event, size: 40),
                    ),
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      b.hallName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      b.categoryLabel.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _categoryGold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      b.locationText.isEmpty ? '—' : b.locationText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        _actionIconButton(
                          icon: Icons.delete_outline,
                          iconColor: Colors.red.shade700,
                          onPressed: () => controller.removeBooking(b.id),
                        ),
                        const SizedBox(width: 8),
                        _actionIconButton(
                          icon: Icons.edit_outlined,
                          iconColor: Colors.grey.shade700,
                          onPressed: () => _openEdit(b),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Align(
                alignment: Alignment.center,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _pricePill,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${b.price.toStringAsFixed(0)} ${BookingsDesignStrings.currencySr}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Localizations.override(
        context: context,
        locale: const Locale('en'),
        child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor:
                  Theme.of(context).colorScheme.surfaceContainerLowest,
              appBar: AppBar(
                backgroundColor: _appBarBlue,
                foregroundColor: Colors.white,
                centerTitle: true,
                elevation: 0,
                title: const Text(
                  BookingsDesignStrings.appBarTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.settings, color: Colors.white),
                    onPressed: () => showSettingsPopup(),
                    tooltip: BookingsDesignStrings.settingsTooltip,
                  ),
                ],
              ),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: double.infinity,
                    color: _cartBarDark,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Obx(
                      () {
                        final _ = controller.bookings.length;
                        final n = controller.visibleCount;
                        final label = n.toString().padLeft(2, '0');
                        return Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              alignment: Alignment.center,
                              color: Colors.white,
                              child: Text(
                                label,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    BookingsDesignStrings.yourCart,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    BookingsDesignStrings.itemsAdded,
                                    style: TextStyle(
                                      color: Color(0xFFB0B0B0),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: Obx(
                      () {
                        final list = controller.visibleBookings;
                        if (list.isEmpty) {
                          return const Center(
                            child: Text(BookingsDesignStrings.emptyBookings),
                          );
                        }
                        return ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                          itemCount: list.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, i) =>
                              _bookingCard(context, list[i]),
                        );
                      },
                    ),
                  ),
                  Material(
                    elevation: 12,
                    color: Theme.of(context).colorScheme.surface,
                    child: SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                        child: Obx(
                          () {
                            final _ = controller.bookings.length;
                            final sub = controller.subtotal;
                            final disc = controller.discountPercent.value;
                            final after = controller.totalAfterDiscount;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey.shade500,
                                      width: 1.2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.only(left: 12),
                                        child: Text(
                                          BookingsDesignStrings.setCode,
                                          style: TextStyle(
                                            color: Color(0xFF616161),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: TextField(
                                          controller:
                                              controller.couponTextController,
                                          onChanged: (_) =>
                                              controller.syncCouponField(),
                                          decoration: const InputDecoration(
                                            hintText: '12345',
                                            border: InputBorder.none,
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8),
                                        child: FilledButton(
                                          style: FilledButton.styleFrom(
                                            backgroundColor: _appBarBlue,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 10,
                                            ),
                                          ),
                                          onPressed: controller.checkCoupon,
                                          child: const Text(
                                            BookingsDesignStrings.check,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  BookingsDesignStrings.totalOrderValue,
                                  style: TextStyle(
                                    color: Color(0xFF757575),
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                if (disc > 0)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Wrap(
                                      crossAxisAlignment:
                                          WrapCrossAlignment.end,
                                      spacing: 10,
                                      runSpacing: 4,
                                      children: [
                                        Text(
                                          '${after.toStringAsFixed(0)} ${BookingsDesignStrings.currencySr}',
                                          style: const TextStyle(
                                            fontSize: 26,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        Text(
                                          '${sub.toStringAsFixed(0)} ${BookingsDesignStrings.currencySr}',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey.shade600,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                else
                                  Text(
                                    '${after.toStringAsFixed(0)} ${BookingsDesignStrings.currencySr}',
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
