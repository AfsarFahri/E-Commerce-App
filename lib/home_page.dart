import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/product.dart';
import 'cart_page.dart';
import 'chat_list_page.dart';
import 'profile_page.dart';
import 'product_detail_page.dart'; // Import halaman detail produk yang baru

// Halaman Utama Aplikasi Toko Online
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _halamanAktif = 0;

  // Daftar halaman yang akan ditampilkan di body
  final List<Widget> _halaman = [
    const _HomePageContent(), // Halaman untuk Home (indeks 0)
    const CartPage(), // Halaman untuk Cart (indeks 1)
    const ChatListPage(), // Halaman untuk Chat (indeks 2)
    const ProfilePage(), // Halaman untuk Profile (indeks 3)
  ];

  @override
  Widget build(BuildContext context) {
    // Warna tema hijau yang konsisten
    const Color primaryGreen = Color(0xFF1B5E20);
    const Color mediumGreen = Color(0xFF81C784);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'My Shop',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: primaryGreen,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: primaryGreen,
              size: 28,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(index: _halamanAktif, children: _halaman),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: primaryGreen.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home_filled, 'Home', 0),
              _buildNavItem(Icons.shopping_cart, 'Cart', 1),
              _buildNavItem(Icons.message, 'Chat', 2),
              _buildNavItem(Icons.person, 'Profile', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = index == _halamanAktif;
    const Color primaryGreen = Color(0xFF1B5E20);
    const Color mediumGreen = Color(0xFF81C784);

    return GestureDetector(
      onTap: () {
        setState(() {
          _halamanAktif = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primaryGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : mediumGreen,
              size: 28,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Widget untuk konten Halaman Utama (Home)
class _HomePageContent extends StatelessWidget {
  const _HomePageContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF1B5E20);
    const Color mediumGreen = Color(0xFF81C784);
    const Color lightGreen = Color(0xFFE8F5E9);
    const Color paleGreen = Color(0xFFDCEDC8);

    final List<String> kategoriList = [
      'All',
      'Mouse',
      'Keyboard',
      'Laptop',
      'HandPhone',
    ];
    final List<Map<String, dynamic>> produkList = [
      {
        'nama': 'Logitect Mouse',
        'harga': 7.99,
        'gambar': 'assets/images/mouse.jpeg',
        'rating': 4.8,
      },
      {
        'nama': 'Fan',
        'harga': 20.99,
        'rating': 4.5,
        'gambar': 'assets/images/kipas.jpeg',
      },
      {
        'nama': 'Keyboard',
        'harga': 34.99,
        'rating': 5.0,
        'gambar': 'assets/images/keyboard.jpg',
      },
      {
        'nama': 'Watch',
        'harga': 15.99,
        'rating': 4.7,
        'gambar': 'assets/images/jam_tangan.png',
      },
      {
        'nama': 'Terminal',
        'harga': 4.99,
        'rating': 4.9,
        'gambar': 'assets/images/terminal.jpg',
      },
      {
        'nama': 'Charger ASUS Laptop',
        'harga': 27.99,
        'rating': 4.6,
        'gambar': 'assets/images/charger.png',
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search, color: mediumGreen),
              filled: true,
              fillColor: lightGreen,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 10,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            height: 120,
            decoration: BoxDecoration(
              color: paleGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Clearance Sales',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryGreen,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Up to 50%',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF388E3C),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Image.asset(
                    'assets/images/jam_tangan.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        color: mediumGreen,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See all',
                  style: TextStyle(color: Color(0xFF4CAF50)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: kategoriList.length,
              itemBuilder: (context, index) {
                final kategori = kategoriList[index];
                final bool isTerpilih = kategori == 'All';
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      // Logika untuk mengubah kategori bisa ditambahkan di sini
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isTerpilih ? primaryGreen : lightGreen,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        kategori,
                        style: TextStyle(
                          color: isTerpilih ? Colors.white : primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: produkList.length,
            itemBuilder: (context, index) {
              final produk = produkList[index];
              return GestureDetector(
                onTap: () {
                  // Navigasi ke ProductDetailPage dan kirim data produk
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        product: Product(
                          id: index
                              .toString(), // or use a unique id if available
                          name: produk['nama'],
                          price: produk['harga'],
                          rating: produk['rating'],
                          image: produk['gambar'],
                        ),
                      ),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: lightGreen,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.asset(
                            produk['gambar'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: const Color(0xFFC8E6C9),
                                child: const Icon(
                                  Icons.image_not_supported,
                                  color: mediumGreen,
                                  size: 50,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    produk['nama'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const Icon(
                                  Icons.favorite_border,
                                  color: mediumGreen,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${produk['rating']}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                                const Spacer(),
                                Text(
                                  '${produk['harga']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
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
        ],
      ),
    );
  }
}
