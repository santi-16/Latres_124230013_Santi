import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:santi_latres/news_models.dart';

class NewsDetail extends StatelessWidget {
  final Results news;
  const NewsDetail({Key? key, required this.news}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("NEWS DETAIL"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(news.imageUrl ?? ''),
            const SizedBox(height: 16),
            Text(
              news.title ?? '',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              news.summary ?? '',
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          launchUrl(Uri.parse(news.url ?? ""));
        },
        icon: const Icon(Icons.open_in_browser),
        label: const Text("See More"),
      ),
    );
  }
}
