import 'package:go_router/go_router.dart';
import 'package:salohiddin_ayubiy/features/about/about_screen.dart';
import 'package:salohiddin_ayubiy/features/battle/battle_screen.dart';
import 'package:salohiddin_ayubiy/features/biography/biography_screen.dart';
import 'package:salohiddin_ayubiy/features/book/books_screen.dart';
import 'package:salohiddin_ayubiy/features/cartoon/cartoons_screen.dart';
import 'package:salohiddin_ayubiy/features/videos/video_screen.dart';
import 'package:salohiddin_ayubiy/features/web/web_screen.dart';
import 'package:salohiddin_ayubiy/features/gallery/gallery_screen.dart';
import 'package:salohiddin_ayubiy/features/home/home_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/biography', builder: (context, state) => BiographyScreen()),
    GoRoute(path: '/web', builder: (context, state) => WebScreen()),
    GoRoute(path: '/gallery', builder: (context, state) => GalleryScreen()),
    GoRoute(path: '/about', builder: (context, state) => AboutScreen()),
    GoRoute(
      path: '/video',
      builder: (context, state) => VideoScreen(),
    ),
    GoRoute(
      path: '/book',
      builder: (context, state) => BooksScreen(),
    ),
    GoRoute(
      path: '/battle',
      builder: (context, state) => BattleScreen(),
    ),
    GoRoute(
      path: '/cartoon',
      builder: (context, state) => CartoonsScreen(),
    )
  ],
);
