import 'package:auto_go_router/auto_go_router.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';

/// Custom path page demonstrating explicit path and name.
///
/// Generated route:
/// - path: '/api/v1/products' (custom, not auto-generated)
/// - name: 'ProductList' (custom, not auto-generated)
///
/// Use explicit path/name when you need specific URLs.
@PageRoute(path: '/api/v1/products', name: 'ProductList')
class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text('Product ${index + 1}'),
            subtitle: Text('SKU: PROD-${1000 + index}'),
            trailing: Text('\$${(index + 1) * 9.99}'),
            onTap: () {
              // Navigate to product detail
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pop(),
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}
