import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> coffeeList = [
    {
      "name": "Cappuccino",
      "price": "180",
      "image": "lib/coffeeshopd/cappucino.jpeg",
      "stockOut": false,
    },
    {
      "name": "Latte",
      "price": "220",
      "image":"lib/coffeeshopd/latte.jpeg",
      "stockOut": false,
    },
    {
      "name": "Espresso",
      "price": "150",
      "image":"lib/coffeeshopd/Espresso.jpeg",
      "stockOut": true,
    },
    {
      "name": "Mocha",
      "price": "250",
      "image": "lib/coffeeshopd/mocha iced.jpeg",
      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",
      "stockOut": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    const brown = Color(0xFF5C3C2A);
    const beige = Color(0xFFEDE0D4);

    final query = _searchController.text.toLowerCase();

    final filteredList = coffeeList.where((item) {
      return item["name"].toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: beige,

      body: SafeArea(
        child: Column(
          children: [

            /// TOP BAR
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.menu, color: brown),

                  Text(
                    "CupfulCanvas",
                    style: GoogleFonts.greatVibes(
                      fontSize: 32,
                      color: brown,
                    ),
                  ),

                  CircleAvatar(
                    backgroundColor: brown.withOpacity(0.2),
                    child: Icon(
                      Icons.person,
                      color: brown,
                    ),
                  ),
                ],
              ),
            ),

            /// SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: "Search coffee...",
                  hintStyle: GoogleFonts.inter(
                    color: brown.withOpacity(0.6),
                  ),
                  prefixIcon: Icon(Icons.search, color: brown),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// CATEGORY
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _categoryChip("All", true),
                  _categoryChip("Hot Coffee", false),
                  _categoryChip("Cold Coffee", false),
                  _categoryChip("Special", false),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// PRODUCT GRID
            Expanded(
              child: filteredList.isEmpty
                  ? Center(
                child: Text(
                  "No coffee found",
                  style: GoogleFonts.inter(
                    color: brown,
                    fontSize: 16,
                  ),
                ),
              )
                  : GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filteredList.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.70,
                ),
                itemBuilder: (context, index) {
                  final item = filteredList[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailScreen(
                            name: item["name"],
                            price: item["price"],
                            image: item["image"],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// IMAGE
                          Expanded(
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                  const BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                  child: Image.asset(
                                    item["image"],
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: CircleAvatar(
                                    radius: 16,
                                    backgroundColor: Colors.white,
                                    child: IconButton(
                                      onPressed:(){
                                        //   Navigator.push(context, MaterialPageRoute(builder: (context)=>FavoritesScreen()));
                                      },
                                      icon :Icon(Icons.favorite_border,
                                        color: brown,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                                if (item["stockOut"])
                                  Container(
                                    decoration: BoxDecoration(
                                      color:
                                      Colors.black.withOpacity(0.5),
                                      borderRadius:
                                      const BorderRadius.vertical(
                                        top: Radius.circular(20),
                                      ),
                                    ),
                                    child: const Center(
                                      child: Text(
                                        "OUT OF STOCK",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          /// DETAILS
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["name"],
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: brown,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  "₹ ${item["price"]}",
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: brown,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                      size: 18,
                                    ),

                                    Text(
                                      "4.8",
                                      style: GoogleFonts.inter(
                                        color: brown,
                                      ),
                                    ),

                                    Container(
                                      decoration: BoxDecoration(
                                        color: brown,
                                        borderRadius:
                                        BorderRadius.circular(10),
                                      ),
                                      child: const Padding(
                                        padding: EdgeInsets.all(6),
                                        child: Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(String title, bool selected) {
    const brown = Color(0xFF5C3C2A);

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: selected ? brown : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: GoogleFonts.inter(
            color: selected ? Colors.white : brown,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// DUMMY PRODUCT DETAIL SCREEN
class ProductDetailScreen extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const ProductDetailScreen({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    const brown = Color(0xFF5C3C2A);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: brown,
        title: Text(name),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Image.network(
            image,
            height: 320,
            width: double.infinity,
            fit: BoxFit.fill,
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  name,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "₹ $price",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    color: brown,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "A delicious premium coffee with rich flavor and smooth texture.",
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}