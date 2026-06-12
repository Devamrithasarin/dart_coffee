import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> favoriteItems = [
      {
        "name": "Cappuccino",
        "price": "180",
        "image": "lib/coffeeshopd/cappucino.jpeg",
      },
      {
        "name": "Latte",
        "price": "220",
        "image": "lib/coffeeshopd/latte.jpeg",
      },
      {
        "name": "Espresso",
        "price": "150",
        "image": "lib/coffeeshopd/Espresso.jpeg",
      },
      {
        "name": "Mocha",
        "price": "250",
        "image": "lib/coffeeshopd/mocha iced.jpeg",
      },
    ];

    return Scaffold(

      appBar: AppBar(
          title: const Text('Favorites'),
          backgroundColor: const Color(0xFF5C3C2A),
          foregroundColor: Colors.white
      ),
      body: Padding(
        padding: const
        EdgeInsets.symmetric(horizontal: 12),

        child: GridView.builder(
          itemCount: favoriteItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final item = favoriteItems[index];

            return Container(

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0,4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18),
                      ),
                      child: Image.asset(
                        item['image'],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const
                    EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          item['name'],
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5C3C2A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '₹${item['price']}',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.red,
                          ),
            ),
                          ElevatedButton(
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5C3C2A),
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {},
                            child: const Text("View"),
                          ),


                        ])

                    ),
                 ] )
            );
          },
        ),
      ),
    );
  }
}