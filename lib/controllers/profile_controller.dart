import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:profile_edit/screens/LoginScreen.dart';

class ProfileController extends GetxController {
  final ImagePicker _imagePicker = ImagePicker();
  
  // Profile data
  final RxString email = 'uluxseju@email.com'.obs;
  final Rx<File?> profileImage = Rx<File?>(null);

  // Notification toggles
  final RxBool pushNotifications = true.obs;
  final RxBool promotionalNotifications = true.obs;

  void togglePushNotifications() {
    pushNotifications.value = !pushNotifications.value;
  }

  void togglePromotionalNotifications() {
    promotionalNotifications.value = !promotionalNotifications.value;
  }

  void navigateToEditProfile() {
    Get.toNamed('/edit-profile');
  }

  void navigateToPaymentMethods() {
    // Navigate to payment methods screen
    Get.snackbar('Payment Methods', 'Feature coming soon');
  }

  void navigateToLocations() {
    // Navigate to locations screen
    // The Get.snackbar call was preventing navigation. It has been removed.
    Get.toNamed('/login');
  }

  void navigateToAddSocialAccount() {
    // Navigate to add social account screen
    Get.snackbar('Add Social Account', 'Feature coming soon');
  }

  void navigateToReferFriends() {
    // Navigate to refer friends screen
    Get.snackbar('Refer Friends', 'Feature coming soon');
  }

  void navigateToContactUs() {
    Get.toNamed('/contact-us');
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image != null) {
        // Save image to app directory
        final Directory appDocDir = await getApplicationDocumentsDirectory();
        final String fileName = 'profile_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final String filePath = path.join(appDocDir.path, fileName);
        
        final File savedImage = await File(image.path).copy(filePath);
        profileImage.value = savedImage;
        
        Get.snackbar('Success', 'Profile image captured successfully');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture image: $e');
    }
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              // Perform logout logic here
              Get.snackbar('Logout', 'Logged out successfully');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
