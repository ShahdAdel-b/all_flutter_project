import 'dart:async';
import 'package:flutter/material.dart';
import 'categories_page.dart';
import 'items_page.dart';
import 'cart_page.dart';
import 'checkout_page.dart';
import 'orders_page.dart';
import 'details_page.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeContent(),
    ItemsPage(),
    CartPage(),
    OffersPage(),
  ];

  void _changePage(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _changePage,
        selectedItemColor: const Color(0xFFD84315),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'المنيو'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'السلة'),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'العروض'),
        ],
      ),
    );
  }
}


class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB71C1C),
        title: const Text('العروض'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/offer1.jpg', fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/offer2.jpg', fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/offer3.jpg', fit: BoxFit.cover),
            ),
            const SizedBox(height: 30),

            const Text(
              "ترقبوا جديدنا!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}


class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final PageController _controller = PageController();
  int _offerIndex = 0;
  late Timer _timer;

  final List<String> offers = [
    'assets/images/offer1.jpg',
    'assets/images/offer2.jpg',
    'assets/images/offer3.jpg',
  ];

  final List<Map<String, String>> mostOrder = [
    {'name': 'برجر دجاج', 'image': 'assets/images/Burger.jpg', 'price': '2500 ريال'},
    {'name': 'شيبس', 'image': 'assets/images/french-fries.jpg', 'price': '1000 ريال'},
    {'name': 'بيتزا ببروني', 'image': 'assets/images/PepperoniPizza.jpg', 'price': '3700 ريال'},
    {'name': 'ستيك ساندويتش', 'image': 'assets/images/Steak-Sandwich.jpg', 'price': '3200 ريال'},
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      _offerIndex = (_offerIndex + 1) % offers.length;
      _controller.animateToPage(
        _offerIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final parent = context.findAncestorStateOfType<_HomeState>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB71C1C),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          children: const [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage('assets/images/Logo.jpg'),
            ),
            SizedBox(width: 10),
            Text('مطعمنا'),
          ],
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFB71C1C)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage('assets/images/Logo.jpg'),
                  ),
                  SizedBox(height: 10),
                  Text('مطعمنا', style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),

            _drawerIndexItem(parent!, Icons.home, 'الرئيسية', 0),
            _drawerIndexItem(parent, Icons.restaurant, 'المنيو', 1),
            _drawerIndexItem(parent, Icons.shopping_cart, 'السلة', 2),
            _drawerIndexItem(parent, Icons.local_offer, 'العروض', 3),

            const Divider(),
            _drawerPageItem(context, Icons.category, 'الفئات', const CategoriesPage()),
            _drawerPageItem(context, Icons.payment, 'إتمام الطلب', const CheckoutPage()),
            _drawerPageItem(context, Icons.receipt_long, 'طلباتي', const OrdersPage()),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            TextField(
              decoration: InputDecoration(
                hintText: 'ابحث عن أكلة...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 160,
              child: PageView.builder(
                controller: _controller,
                itemCount: offers.length,
                itemBuilder: (_, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(offers[index], fit: BoxFit.cover),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CategoriesPage()));
              },
              child: const Text('عرض الفئات'),
            ),

            const SizedBox(height: 12),

            const Text('الأكثر طلباً',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Expanded(
              child: GridView.builder(
                itemCount: mostOrder.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (_, i) {
                  final item = mostOrder[i];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsPage(
                            name: item['name']!,
                            image: item['image']!,
                            price: item['price']!,
                          ),
                        ),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(item['image']!,
                                  fit: BoxFit.cover),
                            ),
                          ),
                          Text(item['name']!,
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(item['price']!),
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

  // حق الدراور
  Widget _drawerIndexItem(
      _HomeState state, IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        state._changePage(index);
      },
    );
  }


  Widget _drawerPageItem(
      BuildContext context, IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => page));
      },
    );
  }
}
