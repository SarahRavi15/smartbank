import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Map<String, List<ProfileItem>> _sections = {
    'Account': [
      ProfileItem(
        icon: Icons.person_outline,
        title: 'Personal Information',
        description: 'Name, phone, address',
        trailing: Icons.chevron_right,
      ),
      ProfileItem(
        icon: Icons.credit_card,
        title: 'Payment Methods',
        description: 'Bank accounts & cards',
        trailing: Icons.chevron_right,
      ),
      ProfileItem(
        icon: Icons.lock_outline,
        title: 'Login & Security',
        description: 'Password, 2FA, biometrics',
        trailing: Icons.chevron_right,
      ),
    ],
    'Preferences': [
      ProfileItem(
        icon: Icons.notifications_outlined,
        title: 'Notifications',
        description: 'Push, email, SMS alerts',
        trailing: Icons.chevron_right,
      ),
      ProfileItem(
        icon: Icons.language,
        title: 'Language',
        description: 'English (US)',
        trailing: Icons.chevron_right,
      ),
      ProfileItem(
        icon: Icons.palette_outlined,
        title: 'Theme',
        description: 'System default',
        trailing: Icons.chevron_right,
      ),
    ],
    'Support': [
      ProfileItem(
        icon: Icons.help_outline,
        title: 'Help Center',
        description: 'FAQs & guides',
        trailing: Icons.chevron_right,
      ),
      ProfileItem(
        icon: Icons.chat_outlined,
        title: 'Contact Us',
        description: '24/7 customer support',
        trailing: Icons.chevron_right,
      ),
      ProfileItem(
        icon: Icons.description_outlined,
        title: 'Terms & Policies',
        description: 'Legal documents',
        trailing: Icons.chevron_right,
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: CustomScrollView(
        slivers: [
          // Profile Header
          SliverAppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Profile Avatar
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.white,
                                child: const Icon(
                                  Icons.person,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'John Doe',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'john.doe@example.com',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        
          // Profile Content
          SliverList(
            delegate: SliverChildBuilderDelegate((context, sectionIndex) {
              final sectionKey = _sections.keys.elementAt(sectionIndex);
              final items = _sections[sectionKey]!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  // Section Header
                  if (sectionIndex > 0) const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      sectionKey,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Section Items
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: items
                          .map(
                            (item) => Column(
                              children: [
                                ProfileListItem(item: item),
                                if (items.indexOf(item) != items.length - 1)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Divider(
                                      height: 1,
                                      color: Colors.grey[200],
                                    ),
                                  ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              );
            }, childCount: _sections.length),
          ),

          // Logout Button
          const SliverToBoxAdapter(
            child: Padding(padding: EdgeInsets.all(20), child: LogoutButton()),
          ),
        ],
      ),
    );
  }
}

class ProfileItem {
  final IconData icon;
  final String title;
  final String description;
  final IconData? trailing;

  ProfileItem({
    required this.icon,
    required this.title,
    required this.description,
    this.trailing,
  });
}

class ProfileListItem extends StatelessWidget {
  final ProfileItem item;

  const ProfileListItem({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF007AFF).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(item.icon, color: const Color(0xFF007AFF), size: 20),
      ),
      title: Text(
        item.title,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),
      subtitle: Text(
        item.description,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
      trailing: Icon(item.trailing, color: Colors.grey[400]),
      onTap: () {
        // Handle item tap
        print('Tapped: ${item.title}');
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}

class LogoutButton extends StatelessWidget {
  const LogoutButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          _showLogoutDialog(context);
        },
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: BorderSide(color: Colors.red.withOpacity(0.3)),
          backgroundColor: Colors.red.withOpacity(0.05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: Colors.red[600], size: 20),
            const SizedBox(width: 8),
            Text(
              'Log Out',
              style: TextStyle(
                color: Colors.red[600],
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Handle logout
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}
