import 'package:flutter/material.dart';
import '../models/author.dart';

/// Author / profile page
class AuthorPage extends StatelessWidget {
  final Author author;
  const AuthorPage({super.key, required this.author});

  @override
  Widget build(BuildContext context) {
    // sample posts images for grid (in real app fetch by author)
    final List<String> posts = List.generate(9, (i) => 'https://picsum.photos/300/300?random=${200 + i}');

    return Scaffold(
      appBar: AppBar(
        title: Text(author.handle, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: Colors.black54),
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFFF5F5F6),
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Column(
              children: [
                CircleAvatar(radius: 40, backgroundImage: NetworkImage(author.avatar)),
                const SizedBox(height: 8),
                Text(author.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text('${author.posts}', style: const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        const Text('Post', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(width: 24),
                    Column(
                      children: [
                        Text(author.followers, style: const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        const Text('Followers', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(onPressed: () {}, child: const Text('Message')),
                    const SizedBox(width: 10),
                    ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.black87), child: const Text('Follow')),
                  ],
                )
              ],
            ),
          ),
          // tabs (grid / videos)
          Container(
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: IconButton(
                    icon: const Icon(Icons.grid_on_outlined),
                    onPressed: () {},
                  ),
                ),
                Expanded(
                  child: IconButton(
                    icon: const Icon(Icons.video_collection_outlined),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
          // grid of posts
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                childAspectRatio: 1,
              ),
              itemCount: posts.length,
              itemBuilder: (_, i) => ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(posts[i], fit: BoxFit.cover),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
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
            icon: const Icon(Icons.bookmark_outline),
            activeIcon: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.purple.shade400,
              child: const Icon(Icons.bookmark, color: Colors.white, size: 20),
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