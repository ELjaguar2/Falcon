
class Article {
  final String title;
  final String? description;
  final String? source;
  final DateTime? publishedAt;
  final String? url;
  final String? urlToImage;

  Article({
    required this.title,
    this.description,
    this.source,
    this.publishedAt,
    this.url,
    this.urlToImage,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'],
      source: json['source'] != null ? json['source']['name'] : 'Unknown Source',
      publishedAt: json['publishedAt'] != null
          ? DateTime.parse(json['publishedAt'])
          : null,
      url: json['url'],
      urlToImage: json['urlToImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'source': {'name': source},
      'publishedAt': publishedAt?.toIso8601String(),
      'url': url,
      'urlToImage': urlToImage,
    };
  }
}
