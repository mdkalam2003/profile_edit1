import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  // Password fields
  final RxString currentPassword = 'chj4x99nc2,#'.obs;
  final RxString newPassword = ''.obs;
  final RxString confirmPassword = ''.obs;

  // Visibility toggles
  final RxBool showCurrentPassword = true.obs;
  final RxBool showNewPassword = false.obs;
  final RxBool showConfirmPassword = false.obs;

  // Validation
  final RxBool isConfirmPasswordValid = false.obs;

  void updateCurrentPassword(String value) {
    currentPassword.value = value;
  }

  void updateNewPassword(String value) {
    newPassword.value = value;
    validatePasswords();
  }

  void updateConfirmPassword(String value) {
    confirmPassword.value = value;
    validatePasswords();
  }

  void validatePasswords() {
    isConfirmPasswordValid.value = 
        newPassword.value.isNotEmpty &&
        confirmPassword.value.isNotEmpty &&
        newPassword.value == confirmPassword.value;
  }

  void toggleCurrentPasswordVisibility() {
    showCurrentPassword.value = !showCurrentPassword.value;
  }

  void toggleNewPasswordVisibility() {
    showNewPassword.value = !showNewPassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  void savePassword() {
    if (currentPassword.value.isEmpty) {
      Get.snackbar('Error', 'Please enter current password');
      return;
    }

    if (newPassword.value.isEmpty) {
      Get.snackbar('Error', 'Please enter new password');
      return;
    }

    if (newPassword.value.length < 6) {
      Get.snackbar('Error', 'Password must be at least 6 characters');
      return;
    }

    if (newPassword.value != confirmPassword.value) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    // Save password logic here
    Get.snackbar('Success', 'Password changed successfully. Please login again.');
    Get.back();
  }
}
