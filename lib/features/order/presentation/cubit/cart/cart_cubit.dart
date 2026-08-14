// import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';

// part 'cart_state.dart';

// class CartCubit extends Cubit<CartState> {
//   CartCubit() : super(CartInitial());

//   final List<CartItemModel> _cartItems = [];

//   // Getters للحصول على البيانات الحالية
//   List<CartItemModel> get cartItems => List.unmodifiable(_cartItems);

//   double get totalCartPrice {
//     return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
//   }

//   // 1. إضافة منتج للسلة
//   void addToCart(CartItemModel newItem) {
//     int index = _cartItems.indexWhere(
//       (item) => item.productId == newItem.productId,
//     );
//     if (index != -1) {
//       _cartItems[index].quantity += newItem.quantity;
//     } else {
//       _cartItems.add(newItem);
//     }
//     _emitCartUpdated();
//   }

//   // 2. تعديل كمية منتج
//   void updateQuantity(int productId, int newQuantity) {
//     int index = _cartItems.indexWhere((item) => item.productId == productId);
//     if (index != -1) {
//       if (newQuantity > 0) {
//         _cartItems[index].quantity = newQuantity;
//       } else {
//         // إذا أصبحت الكمية 0 يمكنك حذف المنتج تلقائياً
//         _cartItems.removeAt(index);
//       }
//       _emitCartUpdated();
//     }
//   }

//   // 3. حذف منتج من السلة
//   void removeFromCart(int productId) {
//     _cartItems.removeWhere((item) => item.productId == productId);
//     _emitCartUpdated();
//   }

//   // 4. تفريغ السلة
//   void clearCart() {
//     _cartItems.clear();
//     _emitCartUpdated();
//   }

//   // ميثود مساعدة لإصدار الحالة الجديدة مع نسخة جديدة من القائمة
//   void _emitCartUpdated() {
//     emit(
//       CartUpdatedState(
//         cartItems: List.from(
//           _cartItems,
//         ), // إرسال نسخة جديدة لضمان إعادة بناء الـ UI
//         totalPrice: totalCartPrice,
//       ),
//     );
//   }

//   /////////////////////////////////
//   ///
// }
import 'package:al_attrash/features/order/data/model/cart/cart_item_model.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart'; // تأكد من المسار الصحيح للموديل
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<CartItemModel> _cartItems = [];

  // 🔴 حقول خاصة بوضع تعديل الطلب القائم
  int? editingOrderId;
  int? editingUserId;
  int? editingOrderStatus;
  int? editingPaymentMethod;

  // Getters للحصول على البيانات الحالية
  List<CartItemModel> get cartItems => List.unmodifiable(_cartItems);

  bool get isEditingOrder => editingOrderId != null;

  double get totalCartPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // 🟢 دالة تحميل بيانات طلب قائم للتعديل عليه داخل السلة
  void loadOrderForEditing(OrderModel order) {
    _cartItems.clear();

    editingOrderId = order.id;
    editingUserId = order.userId;
    editingOrderStatus = order.orderStatus;
    editingPaymentMethod = order.paymentMethod;

    for (final item in order.orderItems) {
      _cartItems.add(
        CartItemModel(
          productId: item.productId,
          name: item.productName, // تمرير الاسم بالحقل المخصص له
          price: item.unitPrice,
          quantity: item.quantity,
          imageUrl: item.productImage!, // تمرير الصورة بالحقل المخصص لها
          categoryName:
              '', // يمكنك تركه فارغاً أو جلب تصنيفه إذا كان متوفراً في item
        ),
      );
    }
    _emitCartUpdated();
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
        // إذا أصبحت الكمية 0 يتم حذف المنتج تلقائياً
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

  // 4. تفريغ السلة وإعادة تعيين وضع التعديل
  void clearCart() {
    _cartItems.clear();
    _resetEditingState();
    _emitCartUpdated();
  }

  // دالة مساعدة لتصفير بيانات التعديل
  void _resetEditingState() {
    editingOrderId = null;
    editingUserId = null;
    editingOrderStatus = null;
    editingPaymentMethod = null;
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
