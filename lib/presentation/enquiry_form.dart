import 'package:flutter/material.dart';

class EnquiryFormScreen extends StatefulWidget {
  const EnquiryFormScreen({super.key});

  @override
  State<EnquiryFormScreen> createState() => _EnquiryFormScreenState();
}

class _EnquiryFormScreenState extends State<EnquiryFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();

  String? _constructionType;
  String? _technicalSupport;

  // Dropdown options
  final List<String> _constructionTypes = [
    'Select Construction Type',
    'Residential',
    'Commercial',
    /*'Industrial',
    'Infrastructure',
    'Institutional'*/
  ];

  final List<String> _technicalSupportOptions = [
    'Select Technical Support',
    'Material',
    'Service',
    'Both',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 600 ;

            return Container(
              color: Colors.yellow.shade100,
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       SizedBox(height:  isMobile?10:20),

                      // Name and Phone Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              isMobile: isMobile,
                              controller: _nameController,
                              label: 'Name',
                              hint: 'Enter your name',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            ),
                          ),
                           SizedBox(width: isMobile?10:16),
                          Expanded(
                            child: _buildTextField(
                              isMobile: isMobile,
                              controller: _phoneController,
                              label: 'Phone',
                              hint: 'Enter phone number',
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your phone number';
                                }
                                if (value.length < 10) {
                                  return 'Enter a valid phone number';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                       SizedBox(height:  isMobile?10:16),

                      // Email and Construction Type Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              isMobile: isMobile,
                              controller: _emailController,
                              label: 'Email',
                              hint: 'Enter your email',
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your email';
                                }
                                if (!value.contains('@')) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                          ),
                           SizedBox(width:  isMobile?10:16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Text(
                                  'Construction Type',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize:  isMobile?13:16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _constructionType,
                                      isExpanded: true,

                                      hint:  Text(
                                        'Select Construction Type',
                                        style: TextStyle(fontSize: isMobile?13:16),
                                      ),
                                      style:  TextStyle(
                                        fontSize: isMobile?13:16,
                                        color: Colors.black,
                                      ),
                                      items: _constructionTypes.map((
                                        String value,
                                      ) {
                                        return DropdownMenuItem<String>(
                                          value:
                                              value ==
                                                  'Select Construction Type'
                                              ? null
                                              : value,
                                          child: Text(value,style:TextStyle(fontSize: isMobile?13:16),),
                                        );
                                      }).toList(),
                                      onChanged: (newValue) {
                                        setState(() {
                                          _constructionType = newValue;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                       SizedBox(height:  isMobile?10:16),

                      // Location and Pincode Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              isMobile: isMobile,
                              controller: _locationController,
                              label: 'Location',
                              hint: 'Enter your location',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your location';
                                }
                                return null;
                              },
                            ),
                          ),
                           SizedBox(width:  isMobile?10:16),
                          Expanded(
                            child: _buildTextField(
                              isMobile: isMobile,
                              controller: _pincodeController,
                              label: 'Pincode',
                              hint: 'Enter pincode',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter pincode';
                                }
                                if (value.length != 6) {
                                  return 'Enter a valid pincode';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                       SizedBox(height:  isMobile?15:24),

                      // Technical Support Required For
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Text(
                            'Technical Support Required For?',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize:  isMobile?13:16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _technicalSupport,
                                isExpanded: true,
                                hint:  Text(
                                  'Select Technical Support',
                                  style: TextStyle(fontSize: isMobile?13:16),
                                ),
                                style:  TextStyle(
                                  fontSize: isMobile?13:16,
                                  color: Colors.black,
                                ),
                                items: _technicalSupportOptions.map((
                                  String value,
                                ) {
                                  return DropdownMenuItem<String>(
                                    value: value == 'Select Technical Support'
                                        ? null
                                        : value,
                                    child: Text(value,style:  TextStyle(fontSize: isMobile?13:16),),

                                  );
                                }).toList(),
                                onChanged: (newValue) {
                                  setState(() {
                                    _technicalSupport = newValue;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                       SizedBox(height:  isMobile?22:32),

                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              // Form is valid, process the data
                              _submitEnquiry();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange.shade800,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child:  Text(
                            'Submit Enquiry',
                            style: TextStyle(
                              fontSize:  isMobile?15:18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField({
    required bool isMobile,
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style:  TextStyle(fontWeight: FontWeight.bold, fontSize: isMobile?13:16),
        ),
        const SizedBox(height: 8),
        TextFormField(
          style: TextStyle(
            fontSize: isMobile?13:16,
          ),
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintStyle: TextStyle(
              fontSize: isMobile?13:16,
            ),
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            filled: true,
            fillColor: Colors.white,
          ),
          validator: validator,
        ),
      ],
    );
  }

  void _submitEnquiry() {
    // Here you would typically send the data to your backend
    final enquiryData = {
      'name': _nameController.text,
      'phone': _phoneController.text,
      'email': _emailController.text,
      'constructionType': _constructionType,
      'location': _locationController.text,
      'pincode': _pincodeController.text,
      'technicalSupport': _technicalSupport,
    };

    print('Enquiry Data: $enquiryData');

    // Show success dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success'),
        content: const Text('Your enquiry has been submitted successfully.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Clear the form
              _formKey.currentState!.reset();
              setState(() {
                _constructionType = null;
                _technicalSupport = null;
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }
}
