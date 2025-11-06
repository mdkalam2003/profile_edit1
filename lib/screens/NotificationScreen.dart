import 'package:flutter/material.dart';

// Main widget for the Notification Screen
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Set the background color for the app bar area
      backgroundColor: const Color(0xFF212121),
      // Use a custom bottom navigation bar
      bottomNavigationBar: const _CustomBottomNavBar(),
      body: SafeArea(
        bottom: false, // Prevent SafeArea from adding padding at the bottom
        child: Column(
          children: [
            // 1. Custom App Bar
            _buildAppBar(),

            // 2. Main Content Area
            Expanded(
              child: Container(
                // White container with rounded top corners
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                // Use ClipRRect to ensure child contents are also clipped
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  child: _buildNotificationList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the custom app bar at the top of the screen.
  Widget _buildAppBar() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.apps, color: Colors.white),
          Text(
            'Notification',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Stack(
            alignment: Alignment.topRight,
            children: [
              Icon(Icons.notifications_none_outlined, color: Colors.white),
              // Red dot on the notification bell
              Padding(
                padding: EdgeInsets.only(top: 2, right: 2),
                child: CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Builds the scrollable list of notifications.
  Widget _buildNotificationList() {
    return ListView(
      padding: const EdgeInsets.all(24.0),
      children: [
        const Text(
          'Today',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 20),

        // Notification Items
        _NotificationTile(
          icon: Icons.notifications,
          iconBackgroundColor: Colors.blue.withOpacity(0.1),
          iconColor: Colors.blue,
          title: 'Reminder',
          subtitle: 'House Shifting - #2F33J scheduled Tomorrow.',
          time: '13min',
        ),

        // For this tile, we use a ClipOval to make the image circular
        _NotificationTile(
          iconWidget: ClipOval(
            child: Image.network(
              'https://i.pravatar.cc/150?img=47', // Placeholder image
              fit: BoxFit.cover,
              width: 48,
              height: 48,
            ),
          ),
          title: 'You have a new Message',
          subtitle: '"Hey! I looked your problem and it\'s fixed now, can you confirm?"',
          time: '1hr',
        ),

        _NotificationTile(
          icon: Icons.check_circle,
          iconBackgroundColor: Colors.green.withOpacity(0.1),
          iconColor: Colors.green,
          title: 'Order Confirmed',
          subtitle: 'Your Vehicle - Mini Van Order is successfully placed.',
          time: '1hr',
        ),

        _NotificationTile(
          icon: Icons.celebration,
          iconBackgroundColor: Colors.pink.withOpacity(0.1),
          iconColor: Colors.pink,
          title: 'Summer Offer',
          subtitle: '49% off on House Painting service untill November 23rd.',
          time: '1hr',
        ),
      ],
    );
  }
}

/// A reusable widget to display a single notification item in the list.
class _NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final IconData? icon;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final Widget? iconWidget; // To allow custom widgets like images

  const _NotificationTile({
    required this.title,
    required this.subtitle,
    required this.time,
    this.icon,
    this.iconBackgroundColor,
    this.iconColor,
    this.iconWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon part
          SizedBox(
            width: 48,
            height: 48,
            child: iconWidget ?? // Use custom widget if provided, otherwise use default icon
                Container(
                  decoration: BoxDecoration(
                    color: iconBackgroundColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: iconColor, size: 24),
                ),
          ),
          const SizedBox(width: 16),
          // Text part
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          // Time part
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              time,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Builds the custom bottom navigation bar with a special "Home" button.
class _CustomBottomNavBar extends StatelessWidget {
  const _CustomBottomNavBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90, // Increased height to accommodate the design
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // The main black navigation bar background
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 70,
              decoration: const BoxDecoration(
                color: Color(0xFF212121),
                // Optional: add a border or shadow
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Spacer for the left side of the home button
                  SizedBox(width: 50),
                  // Other navigation items
                  _BottomNavItem(icon: Icons.description_outlined),
                  SizedBox(width: 80), // Space for the floating Home button
                  _BottomNavItem(icon: Icons.star_border),
                  _BottomNavItem(icon: Icons.person_outline),
                  // Spacer for the right side
                  SizedBox(width: 50),
                ],
              ),
            ),
          ),
          // The "Home" button and its text, positioned on top
          Positioned(
            top: 0,
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF212121),
                      width: 6,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.home,
                      color: Colors.deepOrange,
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Home',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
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

/// A simple stateless widget for the items in the bottom navigation bar.
class _BottomNavItem extends StatelessWidget {
  final IconData icon;

  const _BottomNavItem({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: Colors.grey[600], size: 28);
  }
}