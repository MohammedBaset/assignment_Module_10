import 'package:flutter/material.dart';
import 'package:flutter/services.dart' as services;




class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar (title: Text(args['title'], style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.black, foregroundColor: Colors.white,
          systemOverlayStyle: services.SystemUiOverlayStyle.light,

          centerTitle: true),
      body: ListView(
        children: [
          Image.asset(args['image'], height: 220, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  args['title'],
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'ব্যাচ ${args['batch']}  •  ${args['seatsLeft']} সিট বাকি  •  ${args['daysRemaining']} দিন বাকি',
                  style: TextStyle(color: Colors.grey[700]),
                ),
                const Divider(height: 28),
                Text(
                  'This course covers essential topics with hands-on projects and mentor guidance. Build portfolio-ready work as you progress.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Enroll Now'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SystemUiOverlayStyle {
  static SystemUiOverlayStyle? get light => null;
}
