import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<CartItemModel> _cartItems = [];

  // Getters للحصول على البيانات الحالية
  List<CartItemModel> get cartItems => List.unmodifiable(_cartItems);

  double get totalCartPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // 1. إضافة منتج للسلة
  void addToCart(CartItemModel newItem) {
    int index = _cartItems.indexWhere(
      (item) => item.productId == newItem.productId,
    );
    if (index != -1) {
      _cartItems[index].quantity += newItem.quantity;
    } else {
      _cartItems.add(newItem);
    }
    _emitCartUpdated();
  }

  // 2. تعديل كمية منتج
  void updateQuantity(int productId, int newQuantity) {
    int index = _cartItems.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      if (newQuantity > 0) {
        _cartItems[index].quantity = newQuantity;
      } else {
        // إذا أصبحت الكمية 0 يمكنك حذف المنتج تلقائياً
        _cartItems.removeAt(index);
      }
      _emitCartUpdated();
    }
  }

  // 3. حذف منتج من السلة
  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.productId == productId);
    _emitCartUpdated();
  }

  // 4. تفريغ السلة
  void clearCart() {
    _cartItems.clear();
    _emitCartUpdated();
  }

  // ميثود مساعدة لإصدار الحالة الجديدة مع نسخة جديدة من القائمة
  void _emitCartUpdated() {
    emit(
      CartUpdatedState(
        cartItems: List.from(
          _cartItems,
        ), // إرسال نسخة جديدة لضمان إعادة بناء الـ UI
        totalPrice: totalCartPrice,
      ),
    );
  }
}
