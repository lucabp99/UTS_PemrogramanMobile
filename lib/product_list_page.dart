import 'package:flutter/material.dart';
import 'product_detail_page.dart';
import 'models.dart';

class ProductListPage extends StatelessWidget {
  final String categoryName;

  ProductListPage({required this.categoryName});

  List<Product> getProductsByCategory() {
    final Map<String, List<Product>> productsData = {
      'Makanan': [
        Product(
          name: 'Pizza Uwenak',
          price: 85000,
          imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400',
          category: 'Makanan',
        ),
        Product(
          name: 'Burger King',
          price: 45000,
          imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
          category: 'Makanan',
        ),
        Product(
          name: 'Sushi Set',
          price: 120000,
          imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=400',
          category: 'Makanan',
        ),
        Product(
          name: 'Nasgor Uwenak',
          price: 35000,
          imageUrl: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=400',
          category: 'Makanan',
        ),
        Product(
          name: 'Pasta Carbonara',
          price: 65000,
          imageUrl: 'https://images.unsplash.com/photo-1612874742237-6526221588e3?w=400',
          category: 'Makanan',
        ),
        Product(
          name: 'Sandwich',
          price: 30000,
          imageUrl: 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=400',
          category: 'Makanan',
        ),
      ],
      'Minuman': [
        Product(
          name: 'Kopi Latte',
          price: 25000,
          imageUrl: 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=400',
          category: 'Minuman',
        ),
        Product(
          name: 'Jus Jeruk',
          price: 20000,
          imageUrl: 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=400',
          category: 'Minuman',
        ),
        Product(
          name: 'Teh Hijau',
          price: 15000,
          imageUrl: 'https://images.unsplash.com/photo-1564890369478-c89ca6d9cde9?w=400',
          category: 'Minuman',
        ),
        Product(
          name: 'Smoothie Bowl',
          price: 35000,
          imageUrl: 'https://images.unsplash.com/photo-1590301157890-4810ed352733?w=400',
          category: 'Minuman',
        ),
        Product(
          name: 'Milkshake',
          price: 30000,
          imageUrl: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=400',
          category: 'Minuman',
        ),
        Product(
          name: 'Air Mineral',
          price: 8000,
          imageUrl: 'https://images.unsplash.com/photo-1523362628745-0c100150b504?w=400',
          category: 'Minuman',
        ),
      ],
      'Elektronik': [
        Product(
          name: 'Smartphone',
          price: 3500000,
          imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
          category: 'Elektronik',
        ),
        Product(
          name: 'Laptop',
          price: 8500000,
          imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400',
          category: 'Elektronik',
        ),
        Product(
          name: 'Headphone',
          price: 450000,
          imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
          category: 'Elektronik',
        ),
        Product(
          name: 'Smartwatch',
          price: 1200000,
          imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
          category: 'Elektronik',
        ),
        Product(
          name: 'Tablet',
          price: 4000000,
          imageUrl: 'https://images.unsplash.com/photo-1561154464-82e9adf32764?w=400',
          category: 'Elektronik',
        ),
        Product(
          name: 'Speaker',
          price: 650000,
          imageUrl: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=400',
          category: 'Elektronik',
        ),
      ],
    };

    return productsData[categoryName] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final products = getProductsByCategory();

    return Scaffold(
      appBar: AppBar(
        title: Text('Produk $categoryName'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(product: product),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  
                  Expanded(
                    flex: 3,
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          );
                        },
                      ),
                    ),
                  ),
                  
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            product.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Rp ${product.price.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.green[700],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}