import 'package:flutter/material.dart';

// --- MAIN BOTTOM NAVIGATION BAR WIDGET ---
class EcoKidsBottomNavBar extends StatelessWidget {
  // We use 0 for Home, 1 for Library, 2 is the central FAB (not selectable),
  // 3 for Quizzes, and 4 for Profile.
  final int selectedIndex;
  final Function(int) onItemTapped;

  const EcoKidsBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      // The shape property creates the notch/cutout for the center-docked FAB
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0, // Controls the space around the FAB
      color: Colors.white,
      elevation: 10,
      // Apply a subtle shadow/box decoration like in the screenshot
      surfaceTintColor: Colors.white,

      child: Container(
        height: 60, // Standard height for BottomAppBar content
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            // Left side items: Home (0) and Library (1)
            Row(
              children: <Widget>[
                _buildNavItem(0, Icons.home_filled, 'Home'),
                _buildNavItem(1, Icons.menu_book, 'Library'),
              ],
            ),

            // Right side items: Quizzes (3) and Profile (4)
            Row(
              children: <Widget>[
                _buildNavItem(3, Icons.quiz_sharp, 'Quizzes'),
                _buildNavItem(4, Icons.person_sharp, 'Profile'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build each navigation item
  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = index == selectedIndex;
    // Use the primary orange color for active state, and a muted grey for inactive
    final color = isSelected ? const Color(0xFFFF8C00) : const Color(0xFF95A5A6);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        // The onTap call back is only provided to the four side items (0, 1, 3, 4)
        onTap: () => onItemTapped(index),
        customBorder: const CircleBorder(),
        child: Container(
          // Ensure a minimum size for the tap target
          padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- CENTRAL FLOATING ACTION BUTTON (SCAN/CAMERA) WIDGET ---
class CameraFab extends StatelessWidget {
  final VoidCallback onPressed;

  const CameraFab({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: const Color(0xFFFF8C00), // Primary orange color
      shape: const CircleBorder(), // Makes it a perfect circle
      elevation: 8, // Adds a nice pop-up shadow
      child: const Icon(
        Icons.photo_camera_rounded,
        color: Colors.white,
        size: 30,
      ),
    );
  }
}