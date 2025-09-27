import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/core/mainColors.dart';
import 'package:laza_ecommerce/features/cubit/cart_cubit.dart';
import 'package:laza_ecommerce/features/cubit/order_cubit.dart';
import 'package:laza_ecommerce/features/cubit/user_cubit.dart';
import 'package:laza_ecommerce/features/cubit/apistates.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  void _showModernSnackBar(BuildContext context, String message, Color bgColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        backgroundColor: bgColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        duration: const Duration(seconds: 2),
        elevation: 6,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundColor1, // theme background
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        backgroundColor: Appcolors.backgroundColor1,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartInitial || (state is CartLoaded && state.items.isEmpty)) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.white70),
                  SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add some products to get started',
                    style: TextStyle(fontSize: 14, color: Colors.white60),
                  ),
                ],
              ),
            );
          } else if (state is CartLoaded) {
            final cartItems = state.items;
            final total = context.read<CartCubit>().getCartTotal();

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              // Product Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  item.product.image ?? '',
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 60,
                                      height: 60,
                                      color: Colors.grey.shade200,
                                      child: const Icon(Icons.image, size: 30, color: Colors.grey),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),

                              // Product Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.title ?? 'No Title',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '\$${item.product.price?.toStringAsFixed(2) ?? '0.00'}',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Quantity Controls
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: item.quantity > 1
                                        ? () {
                                            context.read<CartCubit>().updateCartQuantity(
                                              item.product.id ?? 0,
                                              item.quantity - 1,
                                            );
                                          }
                                        : null,
                                    color: Colors.grey,
                                  ),
                                  Text(
                                    '${item.quantity}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: () {
                                      context.read<CartCubit>().updateCartQuantity(
                                        item.product.id ?? 0,
                                        item.quantity + 1,
                                      );
                                    },
                                    color: Appcolors.backgroundColor1,
                                  ),
                                ],
                              ),

                              // Remove Button
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () {
                                  context.read<CartCubit>().removeFromCart(item.product.id ?? 0);
                                  _showModernSnackBar(context, 'Item removed from cart', Colors.redAccent);
                                },
                                color: Colors.red,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Bottom Section with Total and Confirm Button
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Appcolors.backgroundColor1,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: cartItems.isNotEmpty
                              ? () {
                                  // Animated confirmation dialog
                                  showGeneralDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    barrierLabel: '',
                                    barrierColor: Colors.black54,
                                    transitionDuration: const Duration(milliseconds: 300),
                                    pageBuilder: (context, anim1, anim2) {
                                      return const SizedBox.shrink();
                                    },
                                    transitionBuilder: (context, anim1, anim2, child) {
                                      final curvedValue =
                                          Curves.easeInOutBack.transform(anim1.value) - 1.0;
                                      return Transform(
                                        transform: Matrix4.translationValues(
                                              0.0,
                                              curvedValue * -50,
                                              0.0,
                                            )..scale(anim1.value),
                                        child: Opacity(
                                          opacity: anim1.value,
                                          child: AlertDialog(
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            title: const Text('Confirm Order'),
                                            content: Text(
                                              'Total amount: \$${total.toStringAsFixed(2)}\n\nDo you want to confirm this order?',
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.of(context).pop(),
                                                child: const Text('Cancel'),
                                              ),
                                              ElevatedButton(
                                                onPressed: () async {
                                                  try {
                                                    final userState = context.read<UserCubit>().state;

                                                    if (userState is UserLoaded) {
                                                      final cartCubit = context.read<CartCubit>();
                                                      final items =
                                                          List<CartItem>.from(cartCubit.getCartItems());

                                                      await context
                                                          .read<OrderCubit>()
                                                          .createOrderFromCart(
                                                            items,
                                                            userState.user.email,
                                                          );

                                                      for (final item in items) {
                                                        cartCubit.removeFromCart(item.product.id ?? 0);
                                                      }

                                                      Navigator.of(context).pop();
                                                      _showModernSnackBar(
                                                          context,
                                                          'Order confirmed successfully!',
                                                          Appcolors.backgroundColor1);
                                                    } else {
                                                      Navigator.of(context).pop();
                                                      _showModernSnackBar(context,
                                                          'Please login to place an order', Colors.redAccent);
                                                    }
                                                  } catch (e) {
                                                    Navigator.of(context).pop();
                                                    _showModernSnackBar(context,
                                                        'Failed to place order: $e', Colors.redAccent);
                                                  }
                                                },
                                                child: const Text('Confirm'),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: Text(
                            'Confirm Order',
                            style: TextStyle(
                              color: Appcolors.backgroundColor1,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return const Center(child: CircularProgressIndicator(color: Colors.white));
        },
      ),
    );
  }
}
