import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

// Main widget for the Login Screen
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller to manage the text in the phone number field
  final TextEditingController _phoneController = TextEditingController();

  // Variable to hold the selected country data. Default is set to United States.
  Country _selectedCountry = Country(
    phoneCode: '1',
    countryCode: 'US',
    e164Sc: 1,
    geographic: true,
    level: 1,
    name: 'United States',
    example: '2015550123',
    displayName: 'United States',
    displayNameNoCountryCode: 'US',
    e164Key: '1-US-0',
  );

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Welcome Title
              const Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // 2. Subtitle
              Text(
                'Enter your phone number to get started.',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 40),

              // 3. Country Code Picker and Phone Number Field in a single container
              _buildPhoneInputContainer(),
              const SizedBox(height: 32),

              // 4. Privacy and Agreements Text
              const Center(
                child: Text(
                  'Privacy and agreements',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 5. Continue Button
              _buildContinueButton(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds a container that holds both the country picker and the phone number input.
  Widget _buildPhoneInputContainer() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Country Picker part
          _buildCountryPicker(),
          // Divider line
          Divider(height: 1, color: Colors.grey[300]),
          // Phone number input part
          _buildPhoneNumberField(),
        ],
      ),
    );
  }

  /// Builds the country picker dropdown-like widget.
  Widget _buildCountryPicker() {
    return InkWell(
      onTap: () {
        // Show the country picker bottom sheet
        showCountryPicker(
          context: context,
          countryListTheme: CountryListThemeData(
            // Customize the picker theme
            bottomSheetHeight: 500,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20.0),
              topRight: Radius.circular(20.0),
            ),
            inputDecoration: InputDecoration(
              labelText: 'Search',
              hintText: 'Start typing to search',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: const Color(0xFF8C98A8).withOpacity(0.2),
                ),
              ),
            ),
          ),
          onSelect: (Country country) {
            // Update the state with the selected country
            setState(() {
              _selectedCountry = country;
            });
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            // Country Flag
            Text(
              _selectedCountry.flagEmoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 12),
            // Country Name and Code
            Expanded(
              child: Text(
                '${_selectedCountry.name} (+${_selectedCountry.phoneCode})',
                style: const TextStyle(fontSize: 16),
              ),
            ),
            // Dropdown Icon
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  /// Builds the phone number input field.
  Widget _buildPhoneNumberField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: TextField(
        controller: _phoneController,
        keyboardType: TextInputType.phone, // Use the phone number keyboard
        decoration: const InputDecoration(
          hintText: 'Phone number',
          // Remove the default border of the TextField
          border: InputBorder.none,
        ),
      ),
    );
  }

  /// Builds the "Continue" button.
  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Add navigation or phone number validation logic here
          final fullNumber = '+${_selectedCountry.phoneCode}${_phoneController.text}';
          print('Continue with phone number: $fullNumber');
          // Example: Get.to(() => OTPScreen(phoneNumber: fullNumber));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepOrange,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Continue',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
