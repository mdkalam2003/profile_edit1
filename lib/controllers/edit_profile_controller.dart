import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'profile_controller.dart';

class EditProfileController extends GetxController {
  final ImagePicker _imagePicker = ImagePicker();
  
  // Form controllers
  final RxString fullName = 'Michal Jackson'.obs;
  final RxString email = 'uiuxseju@email.com'.obs;
  final RxString phoneNumber = '(+1) 999 999 999'.obs;
  final RxString currentAddress = '907 Valley Drive, Allentown'.obs;
  final RxString zipCode = '18109'.obs;
  final RxString state = 'Pennsylvania'.obs;
  final RxString password = '••••••'.obs;
  
  // Profile image
  final Rx<File?> profileImage = Rx<File?>(null);

  // States list
  final List<String> states = [
    'Pennsylvania',
    'New York',
    'California',
    'Texas',
    'Florida',
    'Illinois',
    'Ohio',
    'Georgia',
  ];

  void updateFullName(String value) {
    fullName.value = value;
  }

  void updateEmail(String value) {
    email.value = value;
  }

  void updatePhoneNumber(String value) {
    phoneNumber.value = value;
  }

  void updateCurrentAddress(String value) {
    currentAddress.value = value;
  }

  void updateZipCode(String value) {
    zipCode.value = value;
  }

  void updateState(String value) {
    state.value = value;
  }

  void updatePassword(String value) {
    password.value = value;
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

  void navigateToChangePassword() {
    Get.toNamed('/change-password');
  }

  void saveChanges({
    required String newFullName,
    required String newEmail,
    required String newPhoneNumber,
    required String newAddress,
    required String newZipCode,
    required String newPassword,
  }) {
    // Update the controller's state from the TextEditingControllers before saving
    fullName.value = newFullName;
    email.value = newEmail;
    phoneNumber.value = newPhoneNumber;
    currentAddress.value = newAddress;
    zipCode.value = newZipCode;
    password.value = newPassword;

    // Validate and save profile changes
    if (fullName.value.isEmpty || email.value.isEmpty) {
      Get.snackbar('Error', 'Please fill in all required fields');
      return;
    }

    // Sync profile data with ProfileController if it exists
    try {
      final profileController = Get.find<ProfileController>();
      profileController.email.value = email.value;
      if (profileImage.value != null) {
        profileController.profileImage.value = profileImage.value;
      }
    } catch (e) {
      // ProfileController might not be initialized, that's okay
    }

    // Save logic here
    Get.snackbar('Success', 'Profile updated successfully');
    Get.back();
  }
}
