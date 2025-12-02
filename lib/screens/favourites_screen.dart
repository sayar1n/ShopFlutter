import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/bottom_nav_bar.dart';
import 'cart_screen.dart';
import 'home_screen.dart';

class FavouritesScreen extends StatefulWidget {
  final List<Product> products;

  const FavouritesScreen({
    super.key,
    required this.products,
  });

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  int _currentIndex = 1;

  void _onNavTap(int index) {
    if (index == _currentIndex) return;

    if (index == 0) {
      // переключение на Shop
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(products: widget.products),
        ),
      );
    } else if (index == 1) {
      // остаемся на Favourites
      setState(() {
        _currentIndex = 1;
      });
    } else if (index == 2) {
      // переключение на Cart
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => CartScreen(products: widget.products),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favouriteProducts =
        widget.products.where((p) => p.isFavorite).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Favourites',
          style: TextStyle(
            color: Colors.black,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemCount: favouriteProducts.length,
        itemBuilder: (context, index) {
          final product = favouriteProducts[index];
          return ProductCard(
            product: product,
            onToggleFavorite: () {
              setState(() {
                product.isFavorite = !product.isFavorite;
              });
            },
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
            // обновление UI после возврата с экрана товара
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


