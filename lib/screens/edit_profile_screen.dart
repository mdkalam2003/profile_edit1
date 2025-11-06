import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:profile_edit/screens/NotificationScreen.dart';
import 'package:profile_edit/screens/SupportChat.dart';
import 'package:profile_edit/screens/custom_dropdown_field.dart';
import '../controllers/edit_profile_controller.dart';
import '../controllers/profile_controller.dart';
import '../class/buildTextField.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_dropdown_field.dart' hide CustomDropdownField;

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final EditProfileController controller;
  late TextEditingController fullNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController zipCodeController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    controller = Get.put(EditProfileController());
    fullNameController = TextEditingController(text: controller.fullName.value);
    emailController = TextEditingController(text: controller.email.value);
    phoneController = TextEditingController(text: controller.phoneNumber.value);
    addressController = TextEditingController(text: controller.currentAddress.value);
    zipCodeController = TextEditingController(text: controller.zipCode.value);
    passwordController = TextEditingController(text: controller.password.value);
    
    // Load existing profile image from ProfileController if available
    try {
      final profileController = Get.find<ProfileController>();
      if (profileController.profileImage.value != null) {
        controller.profileImage.value = profileController.profileImage.value;
      }
    } catch (e) {
      // ProfileController might not be initialized, that's okay
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    zipCodeController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFFFF6B35);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Custom AppBar with rounded corners
          CustomAppBar(
            title: 'Edit Profile',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                // Sync email back to profile controller before going back
                try {
                  final profileController = Get.find<ProfileController>();
                  profileController.email.value = controller.email.value;
                } catch (e) {
                  // ProfileController might not be initialized
                }
                Get.back();
              },
            ),
            actions: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                    onPressed: () {   Get.to(() => const NotificationScreen());},
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 12, right: 12),
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF2C2C2C),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Profile Picture
                          Obx(() => GestureDetector(
                                onTap: () => controller.pickImage(),
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.brown.shade300,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      if (controller.profileImage.value != null)
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(20),
                                          child: Image.file(
                                            controller.profileImage.value!,
                                            width: 150,
                                            height: 150,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      Icon(
                                        Icons.camera_alt,
                                        size: 50,
                                        color: controller.profileImage.value != null
                                            // ignore: deprecated_member_use
                                            ? Colors.white.withOpacity(0.6)
                                            // ignore: deprecated_member_use
                                            : Colors.white.withOpacity(0.8),
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                          const SizedBox(height: 30),

                          // Full Name
                          buildTextField(
                            label: 'Full Name',
                            controller: fullNameController,
                          ),
                          const SizedBox(height: 16),

                          // Email Address
                          buildTextField(
                            label: 'Email Address',
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),

                          // Phone Number
                          buildTextField(
                            label: 'Phone Number',
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            prefixIcon: const Icon(Icons.flag, size: 20, color: Colors.grey),
                            suffixIcon: const Icon(Icons.check_circle, color: Colors.black),
                          ),
                          const SizedBox(height: 16),

                          // Current Address
                          buildTextField(
                            label: 'Current Address',
                            controller: addressController,
                          ),
                          const SizedBox(height: 16),

                          // Zip Code
                          buildTextField(
                            label: 'Zip Code',
                            controller: zipCodeController,
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 16),

                          // State
                          Obx(() => CustomDropdownField(
                                label: 'State',
                                value: controller.state.value,
                                items: controller.states,
                                onChanged: (newValue) {
                                  if (newValue != null) {
                                    controller.updateState(newValue);
                                  }
                                },
                              )),
                          const SizedBox(height: 16),

                          // Password
                          buildTextField(
                            label: 'Password',
                            controller: passwordController,
                            obscureText: true,
                          ),
                          const SizedBox(height: 24),

                          // Change Password Button
                          OutlinedButton(
                            onPressed: controller.navigateToChangePassword,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.white, width: 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Change Password',
                                  style: TextStyle(color: Colors.white, fontSize: 16),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Save Changes Button
                          ElevatedButton(
                            onPressed: () {
                              controller.saveChanges(
                                newFullName: fullNameController.text,
                                newEmail: emailController.text,
                                newPhoneNumber: phoneController.text,
                                newAddress: addressController.text,
                                newZipCode: zipCodeController.text,
                                newPassword: passwordController.text,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: const Text(
                              'Save Changes',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


   
