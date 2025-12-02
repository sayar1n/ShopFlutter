import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import '../widgets/shop_app_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import '../models/product.dart';
import 'cart_screen.dart';
import 'favourites_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<Product>? products;

  const HomeScreen({super.key, this.products});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late final List<Product> _products;
  
  @override
  void initState() {
    super.initState();
    _products = widget.products ?? Product.demoProducts();
  }

  void _onNavTap(int index) {
    if (index == _currentIndex) return;

    if (index == 0) {
      // остаемся на Shop
      setState(() {
        _currentIndex = 0;
      });
    } else if (index == 1) {
      // переключение на Favourites
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => FavouritesScreen(products: _products),
        ),
      );
    } else if (index == 2) {
      // переключение на Cart
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => CartScreen(products: _products),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ShopAppBar(),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // по 2 карточки товара в строке
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemCount: _products.length, // всего карточек столько, сколько товаров в списке
        itemBuilder: (context, index) {
          final product = _products[index];
          return ProductCard(
            product: product,
            // логика переключения "избранного" для товара
            onToggleFavorite: () {
              setState(() {
                product.isFavorite = !product.isFavorite;
              });
            },
            // логика добавления/удаления товара в/из корзины
            onToggleCart: () {
              setState(() {
                if (!product.inCart) {
                  product.inCart = true;
                  if (product.quantity == 0) {
                    product.quantity = 1;
                  }
                } else {
                  product.inCart = false;
                  product.quantity = 0;
                }
              });
            },
            onProductUpdated: () {
              setState(() {});
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}

