import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/news_item.dart';
import 'author_page.dart';

class NewsDetailPage extends StatelessWidget {
  final NewsItem news;
  const NewsDetailPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final author = sampleAuthors[news.sourceHandle];

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 260,
              pinned: true,
              elevation: 0,
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(news.image, fit: BoxFit.cover),
                    // subtle gradient to improve text contrast
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.black.withOpacity(0.35)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    // top buttons overlay
                    Positioned(
                      left: 8,
                      top: 8,
                      child: CircleAvatar(
                        backgroundColor: Colors.black38,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 12,
                      top: 8,
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.black26,
                            child: IconButton(
                              icon: const Icon(Icons.ios_share, color: Colors.white, size: 18),
                              onPressed: () {},
                            ),
                          ),
                          const SizedBox(width: 8),
                          CircleAvatar(
                            backgroundColor: Colors.black26,
                            child: IconButton(
                              icon: const Icon(Icons.bookmark_add_outlined, color: Colors.white, size: 18),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // content container - will overlap the flexible space when scrolled
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                // negative margin not needed because SliverAppBar handles space;
                // give a rounded top so it looks like content lifts above image
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (author != null) {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => AuthorPage(author: author),
                              ),
                            );
                          }
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: NetworkImage(author?.avatar ?? 'https://picsum.photos/80'),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(news.source, style: const TextStyle(fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(Icons.access_time, size: 14, color: Colors.grey),
                                      const SizedBox(width: 6),
                                      Text(news.timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                      const SizedBox(width: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(color: const Color(0xFFF2F2F2), borderRadius: BorderRadius.circular(8)),
                                        child: Text(news.category, style: const TextStyle(fontSize: 12)),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                side: const BorderSide(color: Colors.black12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                foregroundColor: Colors.black87,
                              ),
                              onPressed: () {},
                              child: const Text('Follow'),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(news.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      Text(
                        news.content,
                        style: const TextStyle(fontSize: 15, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(news.image, height: 180, fit: BoxFit.cover),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'The Sheffield metal titans were today confirmed to be topping the bill for the first time at the legendary twin-site event, along with fellow headliners.',
                        style: const TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                      const SizedBox(height: 18),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.expand_more),
                          label: const Text('Read More'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black87,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // add some extra space so the sliver list can scroll comfortably
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),

      // bottom nav tetap seperti sebelumnya
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.teal.shade700,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.teal.shade700,
              child: const Icon(Icons.home, color: Colors.white, size: 20),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.local_fire_department_outlined),
            activeIcon: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.orangeAccent,
              child: const Icon(Icons.local_fire_department, color: Colors.white, size: 20),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.chat_bubble_outline),
            activeIcon: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.purple.shade400,
              child: const Icon(Icons.chat_bubble, color: Colors.white, size: 20),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.blueGrey,
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}