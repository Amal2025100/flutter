import 'package:flutter/material.dart';

class RatingsPreferencesSection extends StatefulWidget {
  final Function(double) onCommunicationRatingChanged;
  final Function(double) onProficiencyLevelChanged;
  final Function(double) onBudgetRangeChanged;
  final GlobalKey<FormState> formKey;

  const RatingsPreferencesSection({
    super.key,
    required this.onCommunicationRatingChanged,
    required this.onProficiencyLevelChanged,
    required this.onBudgetRangeChanged,
    required this.formKey,
  });

  @override
  State<RatingsPreferencesSection> createState() => _RatingsPreferencesSectionState();
}

class _RatingsPreferencesSectionState extends State<RatingsPreferencesSection> {
  double _communicationRating = 3.0;
  double _proficiencyLevel = 50.0;
  double _budgetRange = 500.0;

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
              'Ratings & Preferences',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Communication Rating: ${_communicationRating.toStringAsFixed(1)}',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _communicationRating,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _communicationRating.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() {
                      _communicationRating = value;
                      widget.onCommunicationRatingChanged(value);
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Proficiency Level: ${_proficiencyLevel.toStringAsFixed(0)}%',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _proficiencyLevel,
                  min: 0,
                  max: 100,
                  divisions: 10,
                  label: _proficiencyLevel.toStringAsFixed(0),
                  onChanged: (value) {
                    setState(() {
                      _proficiencyLevel = value;
                      widget.onProficiencyLevelChanged(value);
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Budget Range: \$${_budgetRange.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _budgetRange,
                  min: 0,
                  max: 5000,
                  divisions: 50,
                  label: _budgetRange.toStringAsFixed(0),
                  onChanged: (value) {
                    setState(() {
                      _budgetRange = value;
                      widget.onBudgetRangeChanged(value);
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
