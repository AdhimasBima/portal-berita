class NewsItem {
  final String id;
  final String title;
  final String category;
  final String image;
  final String source;
  final String sourceHandle; // e.g. "cnn.indo"
  final String timeAgo;
  final String content;

  NewsItem({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.source,
    required this.sourceHandle,
    required this.timeAgo,
    required this.content,
  });
}