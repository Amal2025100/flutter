import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/personal_info_section.dart';
import 'widgets/demographics_section.dart';
import 'widgets/datetime_section.dart';
import 'widgets/skills_experience_section.dart';
import 'widgets/ratings_preferences_section.dart';
import 'widgets/submit_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complete Form Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  // بيانات النموذج
  String _fullName = '';
  String _email = '';
  String _password = '';
  String _phoneNumber = '';
  String _age = '';
  String _gender = '';
  String _country = '';
  String _birthDate = '';
  String _preferredTime = '';
  String _skillsExperience = '';
  double _communicationRating = 3.0;
  double _proficiencyLevel = 50.0;
  double _budgetRange = 500.0;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // Print validation message
      print('valide');
      
      // Print all form data to terminal
      print('=' * 50);
      print('Form Data Submitted:');
      print('=' * 50);
      print('Personal Information:');
      print('Full Name: $_fullName');
      print('Email Address: $_email');
      print('Password: $_password');
      print('Phone Number: $_phoneNumber');
      print('Age: $_age');
      print('');
      print('Demographics:');
      print('Gender: $_gender');
      print('Country: $_country');
      print('');
      print('Date & Time:');
      print('Birth Date: $_birthDate');
      print('Preferred Time: $_preferredTime');
      print('');
      print('Skills & Experience:');
      print('Skills: $_skillsExperience');
      print('');
      print('Ratings & Preferences:');
      print('Communication Rating: $_communicationRating');
      print('Proficiency Level: $_proficiencyLevel%');
      print('Budget Range: \$${_budgetRange.toStringAsFixed(2)}');
      print('=' * 50);
      
      // Success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Form submitted successfully! Data printed to terminal.'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Form Example'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Personal Information Section
                PersonalInfoSection(
                  formKey: _formKey,
                  onFullNameChanged: (value) => _fullName = value,
                  onEmailChanged: (value) => _email = value,
                  onPasswordChanged: (value) => _password = value,
                  onPhoneChanged: (value) => _phoneNumber = value,
                  onAgeChanged: (value) => _age = value,
                ),
                const SizedBox(height: 24),
                
                // Demographics Section
                DemographicsSection(
                  formKey: _formKey,
                  onGenderChanged: (value) => _gender = value,
                  onCountryChanged: (value) => _country = value,
                ),
                const SizedBox(height: 24),
                
                // Date & Time Section
                DateTimeSection(
                  formKey: _formKey,
                  onBirthDateChanged: (value) => _birthDate = value,
                  onPreferredTimeChanged: (value) => _preferredTime = value,
                ),
                const SizedBox(height: 24),
                
                // Skills & Experience Section
                SkillsExperienceSection(
                  formKey: _formKey,
                  onSkillsExperienceChanged: (value) => _skillsExperience = value,
                ),
                const SizedBox(height: 24),
                
                // Ratings & Preferences Section
                RatingsPreferencesSection(
                  formKey: _formKey,
                  onCommunicationRatingChanged: (value) => _communicationRating = value,
                  onProficiencyLevelChanged: (value) => _proficiencyLevel = value,
                  onBudgetRangeChanged: (value) => _budgetRange = value,
                ),
                const SizedBox(height: 32),
                
                // Submit Button
                SubmitButton(
                  onPressed: _submitForm,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
