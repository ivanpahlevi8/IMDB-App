import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imdb_apps/features/detail/presentation/page/detail_page.dart';
import 'package:imdb_apps/features/movie/domain/entities/movie_entities.dart';
import 'package:imdb_apps/features/movie/presentation/page/local_movie_detail_page.dart';
import 'package:imdb_apps/features/movie/presentation/page/local_movie_page.dart';
import 'package:imdb_apps/features/movie/presentation/page/top_movie_page.dart';
import 'package:imdb_apps/features/search-series/presentation/page/search_serie_filter_page.dart';
import 'package:imdb_apps/features/search-series/presentation/page/search_serie_page.dart';
import 'package:imdb_apps/features/search/presentation/page/search_movie_detail_page.dart';
import 'package:imdb_apps/features/search/presentation/page/search_movie_filter_page.dart';
import 'package:imdb_apps/features/search/presentation/page/search_page.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/presentation/page/local_serie_detail_page.dart';
import 'package:imdb_apps/features/series/presentation/page/local_series_page.dart';
import 'package:imdb_apps/features/series/presentation/page/series_page.dart';
import 'package:imdb_apps/features/upcoming_movie_country/domain/entity/item_movie_entitiy.dart';
import 'package:imdb_apps/features/upcoming_movie_country/presentation/page/nation_list_selector_page.dart';
import 'package:imdb_apps/features/upcoming_movie_country/presentation/page/upcoming_movie_detail.dart';
import 'package:imdb_apps/features/upcoming_movie_country/presentation/page/upcoming_movie_page.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/serie_item_entity.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/page/serie_nation_list_selector_page.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/page/upcoming_serie_detail_page.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/page/upcoming_serie_timeline_page.dart';
import 'package:imdb_apps/core/services/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServiceLocator();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "IMDB APP",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

final GoRouter _router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MainLayout(child: TopMoviePage()),
    ),
    GoRoute(
        path: '/local-movie',
        builder: (context, state) => const MainLayout(child: LocalMoviePage()),
        routes: [
          GoRoute(
              path: 'detail',
              builder: (context, state) {
                MovieEntities movieItem = state.extra as MovieEntities;

                return LocalMovieDetailPage(movieEntities: movieItem);
              }),
        ]),
    GoRoute(
      path: '/series',
      builder: (context, state) => const MainLayout(child: SeriesPage()),
    ),
    GoRoute(
        path: '/local-serie',
        builder: (context, state) => const MainLayout(child: LocalSeriesPage()),
        routes: [
          GoRoute(
            path: "detail",
            builder: (context, state) {
              // get from extra
              SerieEntities serieEntities = state.extra as SerieEntities;

              return LocalSerieDetailPage(serieEntities: serieEntities);
            },
          )
        ]),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        // get query
        String query = state.uri.queryParameters['id'].toString();

        return DetailPage(id: query);
      },
    ),
    GoRoute(
        path: '/search-movie',
        builder: (context, state) => const MainLayout(child: SearchPage()),
        routes: [
          GoRoute(
              path: 'filter',
              builder: (context, state) => SearchMovieFilterPage()),
          GoRoute(
              path: 'detail',
              builder: (context, state) {
                String query = state.uri.queryParameters['id'].toString();

                return SearchMovieDetailPage(id: query);
              })
        ]),
    GoRoute(
        path: '/search-serie',
        builder: (context, state) => const MainLayout(child: SearchSeriePage()),
        routes: [
          GoRoute(
            path: 'filter',
            builder: (context, state) => SearchSerieFilterPage(),
          )
        ]),
    GoRoute(
        path: '/upcoming-movie',
        builder: (context, state) =>
            const MainLayout(child: NationListSelectorPage()),
        routes: [
          GoRoute(
              path: 'detail',
              builder: (context, state) {
                String query = state.uri.queryParameters['nationId'].toString();

                return UpcomingMoviePage(nationId: query);
              }),
          GoRoute(
              path: 'movie-detail',
              builder: (context, state) {
                ItemMovieEntitiy itemMovie = state.extra as ItemMovieEntitiy;

                return UpcomingMovieDetail(movieItem: itemMovie);
              }),
        ]),
    GoRoute(
        path: '/upcoming-serie',
        builder: (context, state) => const MainLayout(
              child: SerieNationListSelectorPage(),
            ),
        routes: [
          GoRoute(
              path: 'detail',
              builder: (context, state) {
                String query = state.uri.queryParameters['nationId'].toString();

                return UpcomingSerieTimelinePage(nationId: query);
              }),
          GoRoute(
              path: 'serie-detail',
              builder: (context, state) {
                SerieItemEntity serieItem = state.extra as SerieItemEntity;

                return UpcomingSerieDetailPage(serieItem: serieItem);
              }),
        ])
  ],
);

/// ✅ Main Layout that includes AppBar, Drawer, and dynamic body content
class MainLayout extends StatelessWidget {
  final Widget child;
  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("IMDB Apps"),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text("Menu",
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            ExpansionTile(
              title: Text("Movies"),
              leading: Icon(Icons.category), // Optional icon
              children: [
                ListTile(
                  title: const Text("Top Movies"),
                  onTap: () => context.go('/'),
                ),
                ListTile(
                  title: Text("Downloaded Movies"),
                  onTap: () => context.go('/local-movie'),
                ),
              ],
            ),
            ExpansionTile(
              title: Text("Series"),
              leading: Icon(Icons.category),
              children: [
                ListTile(
                  title: const Text("Top Series"),
                  onTap: () => context.go('/series'),
                ),
                ListTile(
                  title: const Text("Downloaded Series"),
                  onTap: () => context.go('/local-serie'),
                )
              ],
            ),
            ExpansionTile(
              title: Text("Search"),
              leading: Icon(Icons.category), // Optional icon
              children: [
                ListTile(
                  title: Text("Search Movie"),
                  onTap: () => context.go('/search-movie'),
                ),
                ListTile(
                  title: Text("Search Series"),
                  onTap: () => context.go('/search-serie'),
                ),
              ],
            ),
            ListTile(
              title: const Text("Upcoming Movie"),
              onTap: () => context.go('/upcoming-movie'),
            ),
            ListTile(
              title: const Text("Upcoming TV Series"),
              onTap: () => context.go('/upcoming-serie'),
            ),
          ],
        ),
      ),
      body: child, // Dynamic content based on the route
    );
  }
}
