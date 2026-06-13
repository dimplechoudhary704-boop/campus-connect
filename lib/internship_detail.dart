import 'package:flutter/material.dart';

import 'opportunity_detail_screen.dart';

class InternshipDetail extends StatelessWidget {
  const InternshipDetail({super.key, required this.data});

  final Map data;

  @override
  Widget build(BuildContext context) {
    return OpportunityDetailScreen(
      data: Map<String, dynamic>.from(data),
      category: 'internship',
    );
  }
}
