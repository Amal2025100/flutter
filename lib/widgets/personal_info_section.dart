import 'package:flutter/material.dart';

class PersonalInfoSection extends StatefulWidget {
  final Function(String) onFullNameChanged;
  final Function(String) onEmailChanged;
  final Function(String) onPasswordChanged;
  final Function(String) onPhoneChanged;
  final Function(String) onAgeChanged;
  final GlobalKey<FormState> formKey;

  const PersonalInfoSection({
    super.key,
    required this.onFullNameChanged,
    required this.onEmailChanged,
    required this.onPasswordChanged,
    required this.onPhoneChanged,
    required this.onAgeChanged,
    required this.formKey,
  });

  @override
  State<PersonalInfoSection> createState() => _PersonalInfoSectionState();
}

class _PersonalInfoSectionState extends State<PersonalInfoSection> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Personal Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            _buildTextField('Full Name *', Icons.person, widget.onFullNameChanged),
            const SizedBox(height: 12),
            _buildTextField('Email Address *', Icons.email, widget.onEmailChanged),
            const SizedBox(height: 12),
            _buildPasswordField('Password *', Icons.lock, widget.onPasswordChanged),
            const SizedBox(height: 12),
            _buildTextField('Phone Number', Icons.phone, widget.onPhoneChanged, TextInputType.phone),
            const SizedBox(height: 12),
            _buildTextField('Age', Icons.cake, widget.onAgeChanged, TextInputType.number),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, Function(String) onSaved, [TextInputType keyboardType = TextInputType.text]) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(icon),
      ),
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please fill this field';
        }
        return null;
      },
      onSaved: (value) => onSaved(value!),
    );
  }

  Widget _buildPasswordField(String label, IconData icon, Function(String) onSaved) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(icon),
      ),
      obscureText: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter password';
        }
        if (value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        return null;
      },
      onSaved: (value) => onSaved(value!),
    );
  }
}
