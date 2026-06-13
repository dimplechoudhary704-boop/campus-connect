import 'package:flutter/material.dart';

import 'opportunity_detail_screen.dart';

class WorkshopDetail extends StatelessWidget {
  const WorkshopDetail({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    return OpportunityDetailScreen(data: data, category: 'workshop');
  }
}
