import 'package:flutter/material.dart';

class SkillsExperienceSection extends StatefulWidget {
  final Function(String) onSkillsExperienceChanged;
  final GlobalKey<FormState> formKey;

  const SkillsExperienceSection({
    super.key,
    required this.onSkillsExperienceChanged,
    required this.formKey,
  });

  @override
  State<SkillsExperienceSection> createState() => _SkillsExperienceSectionState();
}

class _SkillsExperienceSectionState extends State<SkillsExperienceSection> {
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
              'Skills & Experience',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                hintText: 'Enter your skills and experience here...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your skills and experience';
                }
                return null;
              },
              onSaved: (value) => widget.onSkillsExperienceChanged(value!),
            ),
          ],
        ),
      ),
    );
  }
}
