import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../data/sample_data.dart';
import '../models/news_item.dart';
import 'news_detail_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCategoryIndex = -1; // -1 means "all / grid mode"

  // override maps: ubah beberapa data berita tanpa menyentuh sample_data.dart
  final Map<int, String> _overrideTitles = {
    1: 'Kebijakan Baru: Dorong Transformasi Digital Indonesia',
    2: 'Startup Lokal Raih Pendanaan Seri A',
  };
  final Map<int, String> _overrideCategories = {
    2: 'Startup',
    3: 'Teknologi',
  };
  final Map<int, String> _overrideTime = {
    1: '2 jam lalu',
    2: '5 jam lalu',
    3: '1 hari lalu',
  };

  String _titleOf(NewsItem item) => _overrideTitles[item.id] ?? item.title;
  String _categoryOf(NewsItem item) => _overrideCategories[item.id] ?? item.category;
  String _timeOf(NewsItem item) => _overrideTime[item.id] ?? item.timeAgo;

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final currentUser = authService.getCurrentUser();
    final userName = currentUser?['fullName'] ?? 'User';

    final List<NewsItem> filteredNews = (selectedCategoryIndex == -1)
        ? sampleNews
        : sampleNews
            .where((n) =>
                _categoryOf(n).toLowerCase() ==
                sampleCategories[selectedCategoryIndex].toLowerCase())
            .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: selectedCategoryIndex == -1
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () {
                  setState(() {
                    selectedCategoryIndex = -1; 
                  });
                },
              ),
        title: selectedCategoryIndex == -1 ? _buildUserGreeting(userName) : _buildTitleArea(),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 12),
            _buildCategoryRow(),
            const SizedBox(height: 12),

            if (selectedCategoryIndex != -1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        sampleCategories[selectedCategoryIndex],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('View All'),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 6),

            Expanded(
              child: selectedCategoryIndex == -1
                  ? _buildGridView(sampleNews)
                  : _buildListView(
                      filteredNews,
                      sampleCategories[selectedCategoryIndex],
                    ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildUserGreeting(String userName) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal.shade300, Colors.teal.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.newspaper_rounded, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Selamat Datang',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTitleArea() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal.shade300, Colors.teal.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.article_rounded, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        const Text(
          'NewsFeed',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

 Widget _buildSearchBar() {
  return Container(
    height: 48,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 8)],
    ),
    child: Row(
      children: const [
        Icon(Icons.search, color: Colors.grey),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            'Search news, topics, or locations',
            style: TextStyle(color: Colors.grey),
          ),
        ),
        Icon(Icons.tune, color: Colors.grey),
      ],
    ),
  );
}


  Widget _buildCategoryRow() {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: sampleCategories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = selectedCategoryIndex == index;
          return ChoiceChip(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isSelected)
                  const Icon(Icons.check_circle, size: 16, color: Colors.white)
                else
                  const SizedBox(width: 16),
                const SizedBox(width: 6),
                Text(
                  sampleCategories[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.normal,
                  ),
                ),
              ],
            ),
            selected: isSelected,
            backgroundColor: const Color(0xFFF0F0F0),
            selectedColor: Colors.teal.shade700,
            onSelected: (_) {
              setState(() {
                if (selectedCategoryIndex == index) {
                  selectedCategoryIndex = -1;
                } else {
                  selectedCategoryIndex = index;
                }
              });
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView(List<NewsItem> list) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: 4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 240,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        return GestureDetector(
          onTap: () => _openDetail(item),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(color: Color(0x06000000), blurRadius: 8)
              ],
            ),
            clipBehavior: Clip.hardEdge,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // image with subtle gradient overlay
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    children: [
                      Positioned.fill(child: Image.network(item.image, fit: BoxFit.cover)),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Colors.black.withOpacity(0.35)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white70,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _categoryOf(item),
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                  child: Text(
                    _titleOf(item),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, size: 14, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(_timeOf(item),
                          style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      const Spacer(),
                      CircleAvatar(
                        radius: 14,
                        backgroundImage: NetworkImage('https://picsum.photos/40?random=${item.id}'),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildListView(List<NewsItem> list, String categoryTitle) {
    return ListView.separated(
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = list[index];
        return GestureDetector(
          onTap: () => _openDetail(item),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(color: Color(0x04000000), blurRadius: 4)
              ],
            ),
            clipBehavior: Clip.hardEdge,
            child: Row(
              children: [
                SizedBox(
                  width: 132,
                  height: 100,
                  child: Image.network(item.image, fit: BoxFit.cover),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_titleOf(item),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F2F2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(_categoryOf(item),
                              style: const TextStyle(fontSize: 12, color: Colors.black87)),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.access_time, size: 14, color: Colors.grey),
                            const SizedBox(width: 6),
                            Text(_timeOf(item), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage('https://picsum.photos/48?random=${item.id}'),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void _openDetail(NewsItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NewsDetailPage(news: item),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedItemColor: Colors.teal.shade700,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      onTap: (index) {
        if (index == 3) {
          // Open profile page with Navigator.push
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfilePage()),
          );
        }
      },
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.teal.shade700,
            child: const Icon(Icons.home, color: Colors.white, size: 20),
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_fire_department_outlined),
          activeIcon: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.orangeAccent,
            child: const Icon(Icons.local_fire_department, color: Colors.white, size: 20),
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.trending_up_outlined),
          activeIcon: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.purple.shade400,
            child: const Icon(Icons.trending_up, color: Colors.white, size: 20),
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.blueGrey,
            child: const Icon(Icons.person, color: Colors.white, size: 20),
          ),
          label: '',
        ),
      ],
    );
  }
}
