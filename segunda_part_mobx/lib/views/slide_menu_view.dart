import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../viewmodels/slide_menu_view_model.dart';

class SlideMenuView extends StatefulWidget {
  const SlideMenuView({Key? key}) : super(key: key);

  @override
  State<SlideMenuView> createState() => _SlideMenuViewState();
}

class _SlideMenuViewState extends State<SlideMenuView> {
  final SlideMenuViewModel _viewModel = SlideMenuViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.black87, size: 20),
                      onPressed: () => _viewModel.closeMenu(context),
                    ),
                  ),
                  const SizedBox(height: 32),
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: const Color(0xFFF2E6D8),
                    backgroundImage: AssetImage(_viewModel.userAvatar),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _viewModel.userName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _viewModel.userEmail,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 36),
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
                  const Spacer(),
                  SizedBox(
                    width: 125,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => _viewModel.logOut(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Log Out',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            Positioned(
              right: -170,
              top: 70,
              bottom: 70,
              child: GestureDetector(
                onTap: () => _viewModel.closeMenu(context),
                child: Transform.rotate(
                  angle: -0.08,
                  child: Container(
                    width: 260,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 25,
                          offset: const Offset(-10, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        const Icon(Icons.menu, color: Colors.black54, size: 20),
                        const SizedBox(height: 20),
                        const Text(
                          'Enjoy Delicious food',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textBlack,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: Colors.grey.shade100,
                              child: Image.asset('assets/pizza.png', height: 22),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.green, width: 1.5),
                              ),
                              child: Image.asset('assets/burger.png', height: 22),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Popular restaurants',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: Image.asset('assets/burger.png', height: 75),
                                ),
                                const Spacer(),
                                const Text(
                                  'The Macdonalds',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                const Text(
                                  'No 10 opp lekki phase 1',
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
          ],
        ),
      ),
    );
  }
}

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
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.black87, size: 22),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.textBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
