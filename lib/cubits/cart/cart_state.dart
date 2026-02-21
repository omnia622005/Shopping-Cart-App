import '../../models/cart_item.dart';

class CartState {
  final Map<int, CartItem> items;

  const CartState({this.items = const {}});
  int get itemCount =>
      items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  bool isInCart(int productId) => items.containsKey(productId);

  int quantityOf(int productId) => items[productId]?.quantity ?? 0;

  CartState copyWith({Map<int, CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }
}
