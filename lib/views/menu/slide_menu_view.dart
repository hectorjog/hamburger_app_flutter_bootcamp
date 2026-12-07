import 'package:flutter/material.dart';
import '../../core/app_colores.dart';
import '../../viewmodels/slide_menu_view_model.dart';

class SlideMenuView extends StatefulWidget {
  const SlideMenuView({Key? key}) : super(key: key);

  @override
  State<SlideMenuView> createState() => _SlideMenuViewState();
}

class _SlideMenuViewState extends State<SlideMenuView> {
  final SlideMenuViewModel _viewModel = SlideMenuViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SizedBox.expand(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // 1. VISTA PREVIA INCLINADA DE HOME A LA DERECHA
              Positioned(
                right: -115,
                top: 70,
                bottom: 70,
                child: GestureDetector(
                  onTap: () => _viewModel.closeMenu(context),
                  child: Transform.rotate(
                    angle: -0.07,
                    child: Container(
                      width: 260,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 24,
                            offset: const Offset(-8, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          const Icon(Icons.menu, color: Colors.black54, size: 18),
                          const SizedBox(height: 14),
                          const Text(
                            'Enjoy Delicious food',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColores.textBlack,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.grey.shade100,
                                child: Image.asset(
                                  'assets/product_details/pizza.png',
                                  height: 20,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.local_pizza, size: 18),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.green, width: 1.5),
                                ),
                                child: Image.asset(
                                  'assets/product_details/burger.png',
                                  height: 20,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.lunch_dining, size: 18),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Popular restaurants',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6F6F6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Image.asset(
                                      'assets/product_details/burger.png',
                                      height: 80,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, __, ___) => const Icon(Icons.fastfood, size: 48),
                                    ),
                                  ),
                                  const Spacer(),
                                  const Text(
                                    'The Mcdonalds',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    'No 10 opp lekki phase 1',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 9, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // 2. MENÚ LATERAL IZQUIERDO
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 235,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Botón 'X'
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.black87, size: 18),
                          onPressed: () => _viewModel.closeMenu(context),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Avatar, Nombre y Correo
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: const Color(0xFFF2E6D8),
                        backgroundImage: AssetImage(_viewModel.userAvatar),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _viewModel.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColores.textBlack,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _viewModel.userEmail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                      const SizedBox(height: 24),

                      // Opciones
                      _MenuOptionTile(
                        icon: Icons.person_outline,
                        title: 'My profile',
                        onTap: () => _viewModel.navigateToOption(context, 'My profile'),
                      ),
                      _MenuOptionTile(
                        icon: Icons.work_outline,
                        title: 'Payment method',
                        onTap: () => _viewModel.navigateToOption(context, 'Payment method'),
                      ),
                      _MenuOptionTile(
                        icon: Icons.settings_outlined,
                        title: 'Settings',
                        onTap: () => _viewModel.navigateToOption(context, 'Settings'),
                      ),
                      _MenuOptionTile(
                        icon: Icons.chat_bubble_outline,
                        title: 'Help',
                        onTap: () => _viewModel.navigateToOption(context, 'Help'),
                      ),
                      _MenuOptionTile(
                        icon: Icons.description_outlined,
                        title: 'Privacy policy',
                        onTap: () => _viewModel.navigateToOption(context, 'Privacy policy'),
                      ),
                      _MenuOptionTile(
                        icon: Icons.shopping_bag_outlined,
                        title: 'My orders',
                        onTap: () => _viewModel.navigateToOption(context, 'Orders'),
                      ),

                      const Spacer(),

                      // Botón Log Out
                      SizedBox(
                        width: 120,
                        height: 46,
                        child: ElevatedButton(
                          onPressed: () => _viewModel.logOut(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColores.primaryOrange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Log Out',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget auxiliar privado para evitar repetir las filas del menú
class _MenuOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuOptionTile({
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.black87, size: 22),
            const SizedBox(width: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColores.textBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}