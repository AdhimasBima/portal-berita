import '../models/author.dart';
import '../models/news_item.dart';

final List<String> sampleCategories = [
  'Technology',
  'Sports',
  'Business',
  'Entertainment',
  'Music',
  'Food',
];

final List<NewsItem> sampleNews = [
  NewsItem(
    id: '1',
    title: 'Bring Me The Horizon talk headlining Reading & Leeds 2023',
    category: 'Music',
    image: 'https://picsum.photos/800/500?random=11',
    source: 'CNN Indonesia',
    sourceHandle: 'cnn.indo',
    timeAgo: '2 hours ago',
    content:
        'Frontman Oli Sykes told NME how they’re going to make their R+L set feel like a rollercoaster. The band plans an explosive set...',
  ),
  NewsItem(
    id: '2',
    title: 'Google was beloved as an employer for years. Then came change.',
    category: 'Technology',
    image: 'https://picsum.photos/800/500?random=12',
    source: 'Tech Insider',
    sourceHandle: 'tech.insider',
    timeAgo: '3 hours ago',
    content:
        'Google faces new internal changes that are shifting the way employees view stability and opportunity. This article explores these changes...',
  ),
  NewsItem(
    id: '3',
    title: 'London’s Metropolitan Police lets predators go unchecked — report',
    category: 'Breaking News',
    image: 'https://picsum.photos/800/500?random=13',
    source: 'BBC',
    sourceHandle: 'bbc.news',
    timeAgo: '5 hours ago',
    content:
        'An investigation revealed that certain cases were not pursued adequately. Community groups responded to the findings with demands for reform...',
  ),
  NewsItem(
    id: '4',
    title: 'Biden administration demands TikTok’s Chinese owner sell stakes',
    category: 'Technology',
    image: 'https://picsum.photos/800/500?random=14',
    source: 'Reuters',
    sourceHandle: 'reuters',
    timeAgo: '6 hours ago',
    content:
        'Officials argue that national security concerns require a change of ownership. Negotiations continue as both sides present arguments...',
  ),
  NewsItem(
    id: '5',
    title: 'These iconic foods aren’t as old as you think',
    category: 'Food',
    image: 'https://picsum.photos/800/500?random=15',
    source: 'Food Daily',
    sourceHandle: 'fooddaily',
    timeAgo: '1 day ago',
    content:
        'Many classics we assume are centuries old actually originated only decades ago. The history of pizza, for instance, is surprising...',
  ),
  NewsItem(
    id: '6',
    title: 'Keanu Reeves honors Lance Reddick at John Wick premiere',
    category: 'Entertainment',
    image: 'https://picsum.photos/800/500?random=16',
    source: 'Variety',
    sourceHandle: 'variety',
    timeAgo: '2 days ago',
    content:
        'At the recent premiere, Keanu Reeves gave a touching speech honoring his late co-star. Fans gathered to celebrate the film and the legacy...',
  ),
];

final Map<String, Author> sampleAuthors = {
  'cnn.indo': Author(
    handle: 'cnn.indo',
    name: 'CNN Indonesia',
    avatar: 'https://picsum.photos/200?random=101',
    posts: 640,
    followers: '920K',
  ),
  'tech.insider': Author(
    handle: 'tech.insider',
    name: 'Tech Insider',
    avatar: 'https://picsum.photos/200?random=102',
    posts: 420,
    followers: '210K',
  ),
  'bbc.news': Author(
    handle: 'bbc.news',
    name: 'BBC',
    avatar: 'https://picsum.photos/200?random=103',
    posts: 1100,
    followers: '5M',
  ),
  'reuters': Author(
    handle: 'reuters',
    name: 'Reuters',
    avatar: 'https://picsum.photos/200?random=104',
    posts: 890,
    followers: '1.2M',
  ),
  'fooddaily': Author(
    handle: 'fooddaily',
    name: 'Food Daily',
    avatar: 'https://picsum.photos/200?random=105',
    posts: 230,
    followers: '84K',
  ),
  'variety': Author(
    handle: 'variety',
    name: 'Variety',
    avatar: 'https://picsum.photos/200?random=106',
    posts: 510,
    followers: '300K',
  ),
};