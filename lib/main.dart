import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F2EB),
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF73553D),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily Picks.',
                            style: GoogleFonts.poppins(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF493729),
                            ),
                          ),
                          Text(
                            'YOUR LITTLE FAVORITE CORNER',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              letterSpacing: 1.5,
                              color: const Color(0xFF967E69),
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Color(0xFFE9DED0),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.coffee_outlined,
                          color: Color(0xFF73553D),
                          size: 25,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/banner_kopi.jpg',
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'My Favorite Things',
                    style: GoogleFonts.poppins(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF493729),
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'A little collection of things I love.',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: const Color(0xFF967E69),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),


              // statistics
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9DED0),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // total favorites
                    Expanded(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.favorite_outline,
                            color: Color(0xFF73553D),
                            size: 22,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            favoriteItems.length.toString(),
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF493729),
                            ),
                          ),
                          Text(
                            'Favorites',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: const Color(0xFF967E69),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // total categories
                    Expanded(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.category_outlined,
                            color: Color(0xFF73553D),
                            size: 22,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            favoriteItems
                                .map((item) => item.category)
                                .toSet()
                                .length
                                .toString(),
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF493729),
                            ),
                          ),
                          Text(
                            'Categories',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: const Color(0xFF967E69),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // average rating
                    Expanded(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.star_outline,
                            color: Color(0xFF73553D),
                            size: 22,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            calculateAverageRating().toStringAsFixed(1),
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF493729),
                            ),
                          ),
                          Text(
                            'Avg. Rating',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: const Color(0xFF967E69),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // favorite list
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'My Collection',
                        style: GoogleFonts.poppins(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF493729),
                        ),
                      ),
                      Text(
                        '${favoriteItems.length} ITEMS',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          letterSpacing: 1,
                          color: const Color(0xFF967E69),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // menampilkan kartu dari List
                  ...favoriteItems.map((item) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFEFC),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.brown.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          // gambar makanan
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              item.image,
                              width: 95,
                              height: 105,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 12),

                          // informasi makanan
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF493729),
                                  ),
                                ),

                                const SizedBox(height: 3),

                                Text(
                                  '${item.category}  •  ${item.rating}/5',
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    color: const Color(0xFF967E69),
                                  ),
                                ),

                                const SizedBox(height: 7),

                                // status berdasarkan rating
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.rating >= 4.8
                                        ? const Color(0xFFE9DED0)
                                        : const Color(0xFFF3E9DF),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    item.rating >= 4.8
                                        ? 'Must Try'
                                        : 'Recommended',
                                    style: GoogleFonts.poppins(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF73553D),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  item.description ?? 'No description available.',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    color: const Color(0xFF967E69),
                                  ),
                                ),

                                const SizedBox(height: 7),

                                // tombol aksi
                                OutlinedButton(
                                  onPressed: () {
                                    debugPrint(
                                      'Selected item: ${item.name}',
                                    );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF73553D),
                                    side: const BorderSide(
                                      color: Color(0xFFBBA48D),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    'View Details',
                                    style: GoogleFonts.poppins(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
              const SizedBox(height: 20),

              // bottom button
              Column(
                children: [
                  // main button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        debugPrint('Explore My Favorites clicked!');
                      },
                      icon: const Icon(
                        Icons.favorite_rounded,
                        size: 18,
                      ),
                      label: Text(
                        'Explore My Favorites',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF73553D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // footer text
                  Text(
                    'Made with love, just for you.',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: const Color(0xFF967E69),
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class FavoriteItem {
  final String name;
  final String category;
  final double rating;
  final String image;
  final String? description;

  FavoriteItem({
    required this.name,
    required this.category,
    required this.rating,
    required this.image,
    this.description,
  });
}


final List<FavoriteItem> favoriteItems = [
  FavoriteItem(
    name: 'Matcha Latte',
    category: 'Drinks',
    rating: 4.9,
    image: 'assets/images/matcha.jpg',
    description: 'Creamy matcha with fresh milk.',
  ),
  FavoriteItem(
    name: 'Butter Croissant',
    category: 'Food',
    rating: 4.8,
    image: 'assets/images/croissant.jpg',
    description: 'Flaky and buttery French pastry.',
  ),
  FavoriteItem(
    name: 'Caramel Macchiato',
    category: 'Drinks',
    rating: 4.7,
    image: 'assets/images/coffee.jpg',
    description: 'Sweet coffee with caramel flavor.',
  ),
];


double calculateAverageRating() {
  if (favoriteItems.isEmpty) {
    return 0.0;
  }

  double totalRating = 0;

  for (final item in favoriteItems) {
    totalRating += item.rating;
  }

  return totalRating / favoriteItems.length;
}

