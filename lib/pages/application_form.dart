import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ApplicationForm extends StatefulWidget {
  @override
  _ApplicationFormState createState() => _ApplicationFormState();
}

class _ApplicationFormState extends State<ApplicationForm> {
  final _formKey = GlobalKey<FormState>();
  final supabase = Supabase.instance.client;

  // Form controllers
  final _lastNameController = TextEditingController();
  final _givenNameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _birthdateController = TextEditingController();
  final _programController = TextEditingController();
  final _yearLevelController = TextEditingController();
  final _fatherLastNameController = TextEditingController();
  final _fatherGivenNameController = TextEditingController();
  final _fatherMiddleNameController = TextEditingController();
  final _motherLastNameController = TextEditingController();
  final _motherGivenNameController = TextEditingController();
  final _motherMiddleNameController = TextEditingController();
  final _householdNoController = TextEditingController();
  final _incomeController = TextEditingController();
  final _streetController = TextEditingController();
  final _townController = TextEditingController();
  final _provinceController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _tuitionFeeController = TextEditingController();
  final _emailController = TextEditingController();

  String _selectedSex = 'Male';
  String _selectedDisability = 'None';
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TES Application Form'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle("Student's Name"),
              _buildTextField(_lastNameController, 'Last Name', required: true),
              _buildTextField(_givenNameController, 'Given Name', required: true),
              _buildTextField(_middleNameController, 'Middle Name'),

              _buildSectionTitle("Student's Data"),
              _buildTextField(_studentIdController, 'Student ID', required: true),
              _buildTextField(_emailController, 'Email Address', required: true),
              _buildDropdown('Sex', _selectedSex, ['Male', 'Female'], (value) {
                setState(() => _selectedSex = value!);
              }),
              _buildTextField(_birthdateController, 'Birthdate (MM/DD/YYYY)', required: true),
              _buildTextField(_programController, 'Complete Program Name', required: true),
              _buildTextField(_yearLevelController, 'Year Level', required: true),

              _buildSectionTitle("Father's Name"),
              _buildTextField(_fatherLastNameController, 'Last Name'),
              _buildTextField(_fatherGivenNameController, 'Given Name'),
              _buildTextField(_fatherMiddleNameController, 'Middle Name'),

              _buildSectionTitle("Mother's Maiden Name"),
              _buildTextField(_motherLastNameController, 'Last Name'),
              _buildTextField(_motherGivenNameController, 'Given Name'),
              _buildTextField(_motherMiddleNameController, 'Middle Name'),

              _buildSectionTitle("Permanent Address"),
              _buildTextField(_householdNoController, 'DSWD Household No.'),
              _buildTextField(_incomeController, 'Household Per Capita Income', required: true),
              _buildTextField(_streetController, 'Street & Barangay', required: true),
              _buildTextField(_townController, 'Town/City/Municipality', required: true),
              _buildTextField(_provinceController, 'Province', required: true),
              _buildTextField(_zipCodeController, 'Zip Code', required: true),

              _buildSectionTitle("Other Information"),
              _buildTextField(_tuitionFeeController, 'Total Assessment/Tuition Fee', required: true),
              _buildDropdown('Disability', _selectedDisability,
                  ['None', 'Visual', 'Hearing', 'Physical', 'Intellectual', 'Other'],
                      (value) {
                    setState(() => _selectedDisability = value!);
                  }),

              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitApplication,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade800,
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: _isSubmitting
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                    'Submit Application',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue.shade800,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {bool required = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label + (required ? ' *' : ''),
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        validator: required
            ? (value) => value?.isEmpty ?? true ? 'This field is required' : null
            : null,
      ),
    );
  }

  Widget _buildDropdown(String label, String value, List<String> items, Function(String?) onChanged) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      await supabase.from('applications').insert({
        'last_name': _lastNameController.text,
        'given_name': _givenNameController.text,
        'middle_name': _middleNameController.text,
        'student_id': _studentIdController.text,
        'sex': _selectedSex,
        'birthdate': _birthdateController.text,
        'program_name': _programController.text,
        'year_level': _yearLevelController.text,
        'father_last_name': _fatherLastNameController.text,
        'father_given_name': _fatherGivenNameController.text,
        'father_middle_name': _fatherMiddleNameController.text,
        'mother_last_name': _motherLastNameController.text,
        'mother_given_name': _motherGivenNameController.text,
        'mother_middle_name': _motherMiddleNameController.text,
        'household_no': _householdNoController.text,
        'income': _incomeController.text,
        'street': _streetController.text,
        'town': _townController.text,
        'province': _provinceController.text,
        'zip_code': _zipCodeController.text,
        'tuition_fee': _tuitionFeeController.text,
        'disability': _selectedDisability,
        'email': _emailController.text,
        'status': 'pending',
        'created_at': DateTime.now().toIso8601String(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Application submitted successfully!')),
      );

      Navigator.pop(context);
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error submitting application: $error')),
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }
}