import 'package:bhf_customers/presentation/services_view.dart';
import 'package:flutter/material.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final List<String> _servicesOptions = [
    'Surveying',
    'Panning & Designing',
    'Project Management Consultancy',
    'Laboratory Testing',
    'Interior Design',
    'Waterproofing',
    'Repair & Renovation',
    'Painting'
  ];
  var selectedService ="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          color: Colors.yellow.shade100,
          padding: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.only(
              bottom: 20.0,
              left: 12.0,
              right: 12.0,
            ),
            child: Column(
                children: [
                SizedBox(height: 16),
                  ServicesSelector(
                    services: _servicesOptions,
                    onServiceSelected: (selected) {
                      setState(() {
                        selectedService = selected;

                      });
                    },
                  ),
            ],),),
        ),
      ),
    );
  }


}
