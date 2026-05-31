import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/models/cart_item_model.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';
import 'package:usedev_uninassau/src/models/user_model.dart';
import 'package:usedev_uninassau/src/screens/initial_screen.dart';
import 'package:usedev_uninassau/src/services/auth_service.dart';
import 'package:usedev_uninassau/src/widgets/auth_scope.dart';
import 'package:usedev_uninassau/src/widgets/cart_scope.dart';
import 'package:usedev_uninassau/src/screens/initial_screen.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AuthService _authService = AuthService();
  final List<CartItemModel> _cartItems = [];

  UserModel? _currentUser;
  bool _authLoading = true;

  int get _totalItemCount =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get _totalPrice =>
      _cartItems.fold(0, (sum, item) => sum + item.subtotal);

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final user = await _authService.getLoggedInUser();
    if (!mounted) return;
    setState(() {
      _currentUser = user;
      _authLoading = false;
    });
  }

  Future<bool> _login(String email, String password) async {
    final user = await _authService.login(email, password);
    setState(() => _currentUser = user);
    return true;
  }

  Future<bool> _register(String name, String email, String password) async {
    final user = await _authService.register(name, email, password);
    setState(() => _currentUser = user);
    return true;
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    setState(() => _currentUser = null);
  }

  void _addToCart(ProductModel product) {
    setState(() {
      final index =
          _cartItems.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        final current = _cartItems[index];
        _cartItems[index] =
            current.copyWith(quantity: current.quantity + 1);
      } else {
        _cartItems.add(CartItemModel(product: product, quantity: 1));
      }
    });
  }

  void _removeFromCart(int productId) {
    setState(() {
      _cartItems.removeWhere((item) => item.product.id == productId);
    });
  }

  void _incrementQuantity(int productId) {
    setState(() {
      final index =
          _cartItems.indexWhere((item) => item.product.id == productId);
      if (index < 0) return;
      final current = _cartItems[index];
      _cartItems[index] = current.copyWith(quantity: current.quantity + 1);
    });
  }

  void _decrementQuantity(int productId) {
    setState(() {
      final index =
          _cartItems.indexWhere((item) => item.product.id == productId);
      if (index < 0) return;
      final current = _cartItems[index];
      if (current.quantity <= 1) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = current.copyWith(quantity: current.quantity - 1);
      }
    });
  }

  void _clearCart() {
    setState(_cartItems.clear);
  }

  Widget _buildHome() {
    if (_authLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return const InitialScreen();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScope(
      currentUser: _currentUser,
      isLoading: _authLoading,
      login: _login,
      register: _register,
      logout: _logout,
      child: CartScope(
        items: List.unmodifiable(_cartItems),
        totalItemCount: _totalItemCount,
        totalPrice: _totalPrice,
        addToCart: _addToCart,
        removeFromCart: _removeFromCart,
        incrementQuantity: _incrementQuantity,
        decrementQuantity: _decrementQuantity,
        clearCart: _clearCart,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'UseDev',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: _buildHome(),
        ),
      ),

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UseDev',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: InitialScreen(),

    );
  }
}
