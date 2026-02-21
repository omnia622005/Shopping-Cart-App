import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/cart_item.dart';
import '../../models/product.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void addToCart(Product product) {
    final updated = Map<int, CartItem>.from(state.items);
    if (updated.containsKey(product.id)) {
      updated[product.id]!.quantity++;
    } else {
      updated[product.id] = CartItem(product: product);
    }
    emit(state.copyWith(items: updated));
  }

  void removeFromCart(int productId) {
    final updated = Map<int, CartItem>.from(state.items);
    updated.remove(productId);
    emit(state.copyWith(items: updated));
  }

  void increaseQuantity(int productId) {
    final updated = Map<int, CartItem>.from(state.items);
    if (updated.containsKey(productId)) {
      updated[productId]!.quantity++;
      emit(state.copyWith(items: updated));
    }
  }

  void decreaseQuantity(int productId) {
    final updated = Map<int, CartItem>.from(state.items);
    if (updated.containsKey(productId)) {
      if (updated[productId]!.quantity > 1) {
        updated[productId]!.quantity--;
      } else {
        updated.remove(productId);
      }
      emit(state.copyWith(items: updated));
    }
  }

  void clearCart() => emit(const CartState());
}
