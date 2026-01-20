import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lab_test_provider.dart';
import '../providers/booking_provider.dart';
import '../models/lab_test_model.dart';

class CartBottomSheet extends StatelessWidget {
  const CartBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Consumer<LabTestProvider>(
          builder: (context, labTestProvider, child) {
            final cartItems = labTestProvider.getCartItems();
            final total = labTestProvider.getCartTotal();

            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your Cart',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: cartItems.isEmpty
                        ? const Center(
                            child: Text('Your cart is empty'),
                          )
                        : ListView.builder(
                            controller: scrollController,
                            itemCount: cartItems.length,
                            itemBuilder: (context, index) {
                              final test = cartItems[index];
                              return ListTile(
                                title: Text(test.name),
                                subtitle: Text('₹${test.discountPrice}'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove),
                                      onPressed: () =>
                                          labTestProvider.removeFromCart(test),
                                    ),
                                    Text(test.cartQuantity.toString()),
                                    IconButton(
                                      icon: const Icon(Icons.add),
                                      onPressed: () =>
                                          labTestProvider.addToCart(test),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                  if (cartItems.isNotEmpty) ...[
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '₹$total',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ElevatedButton(
                        onPressed: () => _showBookingTimeSlot(
                            context, cartItems, labTestProvider),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: const Text('Book Now'),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showBookingTimeSlot(BuildContext context, List<LabTest> cartItems,
      LabTestProvider labTestProvider) {
    String? selectedTimeSlot;
    final addressController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select Time Slot',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  _buildTimeSlot(context, '9:00 AM - 10:00 AM',
                      selectedTimeSlot, (time) => selectedTimeSlot = time),
                  _buildTimeSlot(context, '10:00 AM - 11:00 AM',
                      selectedTimeSlot, (time) => selectedTimeSlot = time),
                  _buildTimeSlot(context, '11:00 AM - 12:00 PM',
                      selectedTimeSlot, (time) => selectedTimeSlot = time),
                  _buildTimeSlot(context, '12:00 PM - 1:00 PM',
                      selectedTimeSlot, (time) => selectedTimeSlot = time),
                  _buildTimeSlot(context, '2:00 PM - 3:00 PM', selectedTimeSlot,
                      (time) => selectedTimeSlot = time),
                  _buildTimeSlot(context, '3:00 PM - 4:00 PM', selectedTimeSlot,
                      (time) => selectedTimeSlot = time),
                  _buildTimeSlot(context, '4:00 PM - 5:00 PM', selectedTimeSlot,
                      (time) => selectedTimeSlot = time),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: 'Collection Address',
                  hintText: 'Enter your address for sample collection',
                ),
              ),
              const SizedBox(height: 16),
              Consumer<BookingProvider>(
                builder: (context, bookingProvider, child) {
                  return ElevatedButton(
                    onPressed: () async {
                      if (selectedTimeSlot == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select a time slot'),
                          ),
                        );
                        return;
                      }

                      if (addressController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please enter your address'),
                          ),
                        );
                        return;
                      }

                      try {
                        await bookingProvider.createBooking(
                          tests: cartItems,
                          selectedTimeSlot: selectedTimeSlot!,
                          address: addressController.text,
                        );

                        Navigator.pop(context); // Close time slot selection
                        Navigator.pop(context); // Close cart
                        labTestProvider.clearCart();

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Booking successful!'),
                          ),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: ${e.toString()}'),
                          ),
                        );
                      }
                    },
                    child: bookingProvider.isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Confirm Booking'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSlot(
    BuildContext context,
    String time,
    String? selectedTime,
    Function(String) onSelect,
  ) {
    final isSelected = time == selectedTime;
    return GestureDetector(
      onTap: () => onSelect(time),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8.0),
          color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.white,
        ),
        child: Text(
          time,
          style: TextStyle(
            color: isSelected ? Colors.blue : Colors.black,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
