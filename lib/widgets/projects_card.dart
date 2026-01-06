import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class ProjectsCard extends StatelessWidget {
  const ProjectsCard({super.key,
    required this.title,
    required this.description,
    required this.picture,
    required this.site
  });

  final String title;
  final String description;
  final String picture;
  final String site;

  Future<void> _launchUrl() async {
    final Uri url = Uri.parse(site);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $site');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation:4,
      color: Colors.white38.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 12.0,),
            FittedBox(
              child: Text(title,
              style: TextStyle(
                fontSize: 25,
                color: Colors.white38
              ),
              ),
            ),
            Divider(),
            SizedBox(height: 12.0,),
            Text(description,
            style: TextStyle(
              fontSize: 16,
            ),
            ),
            SizedBox(height: 12.0,),
            FittedBox(
              child: Card(
                child: Image.asset(picture),
              ),
            ),
            SizedBox(height: 12.0,),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                elevation: 4.4,
              ),
              onPressed:_launchUrl, 
            child: Text(
              'View',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600
              ),
              ),),
          ],
        ),
      ),
    );
  }
}