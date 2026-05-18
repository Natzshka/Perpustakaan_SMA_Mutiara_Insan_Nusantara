import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../widgets/clock_card.dart';
import '../../controllers/admin_controller.dart';
import '../../models/adminModel.dart';
import '../../core/session.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
  class _ProfileScreenState extends State<ProfileScreen> {

    bool isDarkMode = false;

    final AdminController adminController = AdminController();
    AdminModel? admin;

    bool isLoading = true;

    @override
    void initState() {
      super.initState();

      loadAdmin();
    }

    Future<void> loadAdmin() async {

      final result =
      await adminController.getAdmin(
        Session.username!,
      );

      setState(() {
        admin = result;
        isLoading = false;
      });
    }

    @override
    Widget build(BuildContext context) {

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: 0,
            left: 20,
            right: 20,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              /// CLOCK CARD
              const AppClockCard(),

              const SizedBox(height: 20),

              /// PROFILE CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.08),
                  ),
                ),

                child: Column(
                  children: [

                    /// PROFILE IMAGE
                    Stack(
                      children: [

                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.indigo,
                              width: 2,
                            ),
                          ),

                          child: const CircleAvatar(
                            radius: 48,
                            backgroundImage: NetworkImage(
                              'https://i.pinimg.com/736x/89/16/4b/89164b585f8f9f0f4f4f8b3b8e5e8f14.jpg',
                            ),
                          ),
                        ),

                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding:
                            const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color:
                              const Color(0xFF5A5CE5),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              LucideIcons.pencil,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// NAME
                    Text(
                      admin?.nama ?? 'Loading...',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2041),
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// ROLE
                    Text(
                      'Pustakawan',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// SECTION TITLE
              Text(
                'PENGATURAN',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 16),

              /// SETTINGS CARD
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.08),
                  ),
                ),

                child: Column(
                  children: [

                    _buildSettingTile(
                      icon: LucideIcons.user,
                      title: 'Kelola Akun',
                      color: Colors.indigo,
                      onTap: () {},
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      child: Divider(
                        color: Colors.grey.withOpacity(0.2),
                        height: 1,
                      ),
                    ),

                    _buildSettingTile(
                      icon: LucideIcons.shieldCheck,
                      title: 'Keamanan',
                      color: Colors.indigo,
                      onTap: () {},
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      child: Divider(
                        color: Colors.grey.withOpacity(0.2),
                        height: 1,
                      ),
                    ),

                    _buildSwitchTile(
                      icon: LucideIcons.moon,
                      title: 'Mode Gelap',
                      value: isDarkMode,
                      onChanged: (value) {
                        setState(() {
                          isDarkMode = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// LOGOUT BUTTON
              OutlinedButton.icon(
                onPressed: () {},

                style: OutlinedButton.styleFrom(
                  minimumSize:
                  const Size(double.infinity, 58),

                  side: BorderSide(
                    color: Colors.red.withOpacity(0.2),
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(24),
                  ),
                ),

                icon: const Icon(
                  LucideIcons.logOut,
                  color: Colors.red,
                ),

                label: const Text(
                  'Keluar',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),

      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius:
          BorderRadius.circular(16),
        ),
        child: Icon(
          icon,
          color: color,
          size: 24,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1F2041),
        ),
      ),

      trailing: Icon(
        LucideIcons.chevronRight,
        color: Colors.grey.shade500,
      ),

      onTap: onTap,
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),

      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.indigo.withOpacity(0.10),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          icon,
          color: Colors.indigo,
          size: 24,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),

      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}