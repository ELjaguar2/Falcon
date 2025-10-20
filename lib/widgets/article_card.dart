
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/models/article.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onSave;

  const ArticleCard({super.key, required this.article, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (article.urlToImage != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
              child: Image.network(
                article.urlToImage!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: Icon(Icons.broken_image, size: 50)),
                  );
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                if (article.description != null)
                  Text(
                    article.description!,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      article.source ?? 'Unknown Source',
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                    if (article.publishedAt != null)
                      Text(
                        DateFormat.yMMMd().format(article.publishedAt!),
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                  ],
                ),
                const SizedBox(height: 16.0),
                if (article.url != null)
                  GestureDetector(
                    onTap: () async {
                      final Uri url = Uri.parse(article.url!);
                      if (!await launchUrl(url)) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Could not launch $url')),
                        );
                      }
                    },
                    child: const Text(
                      'Read full article',
                      style: TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red, size: 40),
                  onPressed: onSave,
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.black, size: 40),
                  onPressed: () {
                    // Swiper will handle moving to the next card
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
