import 'package:flutter/material.dart';

class DemographicsSection extends StatefulWidget {
  final Function(String) onGenderChanged;
  final Function(String) onCountryChanged;
  final GlobalKey<FormState> formKey;

  const DemographicsSection({
    super.key,
    required this.onGenderChanged,
    required this.onCountryChanged,
    required this.formKey,
  });

  @override
  State<DemographicsSection> createState() => _DemographicsSectionState();
}

class _DemographicsSectionState extends State<DemographicsSection> {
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
              'Demographics',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            _buildDropdownField(
              'Select your gender',
              Icons.person_outline,
              ['Male', 'Female', 'Prefer not to say'],
              widget.onGenderChanged,
            ),
            const SizedBox(height: 12),
            _buildDropdownField(
              'Select your country',
              Icons.location_on,
              ['United States', 'Canada', 'United Kingdom', 'Australia', 'Germany', 'France', 'Japan', 'India', 'Brazil'],
              widget.onCountryChanged,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField(String label, IconData icon, List<String> items, Function(String) onSaved) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(icon),
      ),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select a value';
        }
        return null;
      },
      onChanged: (value) {},
      onSaved: (value) => onSaved(value!),
    );
  }
}
