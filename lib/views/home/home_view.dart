import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../viewmodels/home_view_model.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeViewModel _viewModel = HomeViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.black87),
                    onPressed: () => _viewModel.openSlideMenu(context),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      const Text(
                        'Delivery to',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Row(
                        children: const [
                          Text(
                            'lekki phase 1, Estate',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColores.primaryOrange,
                            ),
                          ),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColores.primaryOrange,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/avatar/avatar.png'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              const Text(
                'Enjoy Delicious food',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textBlack,
                ),
              ),
              const SizedBox(height: 20),

              AnimatedBuilder(
                animation: _viewModel,
                builder: (context, child) {
                  return SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _viewModel.categories.length,
                      itemBuilder: (context, index) {
                        final category = _viewModel.categories[index];
                        final isSelected = _viewModel.selectedCategoryIndex == index;

                        return GestureDetector(
                          onTap: () => _viewModel.selectCategory(index),
                          child: Container(
                            margin: const EdgeInsets.only(right: 16),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected ? Colors.green : Colors.transparent,
                                      width: 2,
                                    ),
                                    color: Colors.grey.shade100,
                                  ),
                                  child: Image.asset(
                                    category['image']!,
                                    height: 35,
                                    width: 35,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  category['name']!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    color: isSelected ? Colors.green : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Popular restaurants',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColores.textBlack,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'View all(29)',
                      style: TextStyle(color: AppColores.primaryOrange, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => _viewModel.openProductDetails(context),
                      child: Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Image.asset(
                                'assets/product_details/burger.png',
                                height: 100,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              'Big cheese burger',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'No 10 opp lekki phase 1 bridge in sangotedo estate',
                              style: TextStyle(fontSize: 10, color: Colors.grey),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: const [
                                Icon(Icons.star, color: Colors.amber, size: 14),
                                SizedBox(width: 4),
                                Text('4+', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                Spacer(),
                                Icon(Icons.favorite_border, color: Colors.red, size: 16),
                              ],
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
      ),

      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: AppColores.primaryOrange),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.grey),
              onPressed: () {},
            ),
            Container(
              decoration: const BoxDecoration(
                color: AppColores.primaryOrange,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.search, color: Colors.white),
                onPressed: () {},
              ),
            ),
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.grey),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.shopping_cart_outlined, color: Colors.grey),
              onPressed: () => _viewModel.openCart(context),
            ),
          ],
        ),
      ),
    );
  }
}

/*
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () {},
                    ),
                    const Text(
                      "Delivery to",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const CircleAvatar(
                      backgroundImage: AssetImage('assets/avatar/avatar.png'),
                    )
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Enjoy Delicious Food",
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                CategoriesList(),

                const SizedBox(height: 30),

                Row(
                  //crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: .spaceBetween,
                  children: [

                    const Text(
                      'Popular restaurants',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                   TextButton(
                      onPressed: () {},
                      child: const Text(
                        "View all (29)",
                        style: TextStyle(
                          color: Color(0xFFFF6B35),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30,),

                RestaurantList(),




              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/