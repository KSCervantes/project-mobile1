import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> applications = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadApplications();
  }

  Future<void> _loadApplications() async {
    try {
      final response = await supabase
          .from('applications')
          .select()
          .order('created_at', ascending: false);

      setState(() {
        applications = List<Map<String, dynamic>>.from(response);
        _isLoading = false;
      });
    } catch (error) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading applications: $error')),
      );
    }
  }

  Future<void> _showLogoutDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User must tap button to dismiss
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 8),
              Text('Confirm Logout'),
            ],
          ),
          content: Text('Are you sure you want to logout?'),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text('Logout'),
              onPressed: () async {
                Navigator.of(context).pop(); // Close dialog
                await supabase.auth.signOut();
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Remove the back arrow
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            // Add logo
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/NEMSU SCHOLARLINK.png', // Change this to your actual file name
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback to icon if image fails to load
                    return Icon(
                      Icons.school,
                      color: Colors.blue.shade800,
                      size: 24,
                    );
                  },
                ),
              ),
            ),
            SizedBox(width: 12),
            Text('Admin Dashboard'),
          ],
        ),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: Icon(Icons.logout), onPressed: _showLogoutDialog),
        ],
      ),
      body:
          _isLoading
              ? Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                onRefresh: _loadApplications,
                child: ListView.builder(
                  itemCount: applications.length,
                  itemBuilder: (context, index) {
                    final app = applications[index];
                    return Card(
                      margin: EdgeInsets.all(8),
                      child: ExpansionTile(
                        title: Text('${app['given_name']} ${app['last_name']}'),
                        subtitle: Text(
                          'Status: ${app['status']?.toUpperCase() ?? 'PENDING'}',
                        ),
                        trailing: _buildStatusChip(app['status']),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Application Information Section
                                _buildSectionHeader('Application Information'),
                                _buildInfoRow('Student ID', app['student_id']),
                                _buildInfoRow(
                                  'Application Date',
                                  _formatDate(app['created_at']),
                                ),
                                _buildInfoRow('Email', app['email']),

                                SizedBox(height: 16),

                                // Student Information Section
                                _buildSectionHeader('Student Information'),
                                _buildInfoRow('Last Name', app['last_name']),
                                _buildInfoRow('Given Name', app['given_name']),
                                _buildInfoRow(
                                  'Middle Name',
                                  app['middle_name'],
                                ),
                                _buildInfoRow('Sex', app['sex']),
                                _buildInfoRow(
                                  'Birthdate',
                                  _formatDate(app['birthdate']),
                                ),
                                _buildInfoRow(
                                  'Complete Program Name',
                                  app['program_name'],
                                ),
                                _buildInfoRow('Year Level', app['year_level']),

                                SizedBox(height: 16),

                                // Father's Information Section
                                _buildSectionHeader('Father\'s Information'),
                                _buildInfoRow(
                                  'Last Name',
                                  app['father_last_name'],
                                ),
                                _buildInfoRow(
                                  'Given Name',
                                  app['father_given_name'],
                                ),
                                _buildInfoRow(
                                  'Middle Name',
                                  app['father_middle_name'],
                                ),

                                SizedBox(height: 16),

                                // Mother's Information Section
                                _buildSectionHeader('Mother\'s Maiden Name'),
                                _buildInfoRow(
                                  'Last Name',
                                  app['mother_last_name'],
                                ),
                                _buildInfoRow(
                                  'Given Name',
                                  app['mother_given_name'],
                                ),
                                _buildInfoRow(
                                  'Middle Name',
                                  app['mother_middle_name'],
                                ),

                                SizedBox(height: 16),

                                // Address and Financial Information Section
                                _buildSectionHeader(
                                  'Address & Financial Information',
                                ),
                                _buildInfoRow(
                                  'DSWD Household No.',
                                  app['dswd_household_no'],
                                ),
                                _buildInfoRow(
                                  'Household Per Capita Income',
                                  app['income'],
                                ),
                                _buildInfoRow(
                                  'Street & Barangay',
                                  app['street'],
                                ),
                                _buildInfoRow(
                                  'Town/City/Municipality',
                                  app['town'],
                                ),
                                _buildInfoRow('Province', app['province']),
                                _buildInfoRow('ZIP Code', app['zip_code']),

                                SizedBox(height: 16),

                                // Academic Information Section
                                _buildSectionHeader('Academic Information'),
                                _buildInfoRow(
                                  'Total Assessment/Tuition Fee',
                                  app['tuition_fee'],
                                ),
                                _buildInfoRow('Disability', app['disability']),

                                SizedBox(height: 20),

                                // Action Buttons
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton.icon(
                                      onPressed:
                                          () => _updateStatus(
                                            app['id'],
                                            'approved',
                                          ),
                                      icon: Icon(
                                        Icons.check,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        'Approve',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                      ),
                                    ),
                                    ElevatedButton.icon(
                                      onPressed:
                                          () => _updateStatus(
                                            app['id'],
                                            'rejected',
                                          ),
                                      icon: Icon(
                                        Icons.close,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        'Reject',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                      ),
                                    ),
                                    ElevatedButton.icon(
                                      onPressed:
                                          () => _sendEmail(
                                            '${app['given_name']} ${app['last_name']}',
                                          ),
                                      icon: Icon(
                                        Icons.email,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        'Email',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.blue.shade800,
        ),
      ),
    );
  }

  Widget _buildStatusChip(String? status) {
    Color color;
    switch (status) {
      case 'approved':
        color = Colors.green;
        break;
      case 'rejected':
        color = Colors.red;
        break;
      default:
        color = Colors.orange;
    }

    return Chip(
      label: Text(
        status?.toUpperCase() ?? 'PENDING',
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: color,
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              '$label:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(
              value ?? 'N/A',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  Future<void> _updateStatus(int id, String status) async {
    try {
      await supabase
          .from('applications')
          .update({'status': status})
          .eq('id', id);
      _loadApplications();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Application $status successfully')),
      );
    } catch (error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error updating status: $error')));
    }
  }

  Future<void> _sendEmail(String studentName) async {
    final app = applications.firstWhere(
      (a) => '${a['given_name']} ${a['last_name']}' == studentName,
    );
    final String email = app['email'] ?? '';

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No email address available for this student')),
      );
      return;
    }

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query:
          'subject=TES Scholarship Update&body=Dear $studentName,\n\nRegarding your TES scholarship application...',
    );

    try {
      await launchUrl(emailUri);
    } catch (error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not open email app')));
    }
  }
}
