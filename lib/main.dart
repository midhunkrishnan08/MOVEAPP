import 'package:flutter/material.dart';
import 'package:moveapp/utils/text.dart';
import 'package:moveapp/widgets/files/toprated.dart';
import 'package:moveapp/widgets/files/trending.dart';
import 'package:moveapp/widgets/files/tv.dart';
import 'package:tmdb_api/tmdb_api.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Home(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(brightness: Brightness.dark, primaryColor: Colors.green),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List trendingMovies = [];
  List topRatedMovies = [];
  List tv = [];
  String apiKey = '2169e65967da880e1977a3d131171c54';
  final readaccessToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyMTY5ZTY1OTY3ZGE4ODBlMTk3N2EzZDEzMTE3MWM1NCIsIm5iZiI6MTc2NTI3MzMzOC40NzEsInN1YiI6IjY5MzdlZWZhNjI4NjRjYTJhODNjZTdjOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Ph9qyQNYlJVt45Kk4PCQ2POvtM-gSvOJZXI6KXcJKCo';

  @override
  void initState() {
    super.initState();
    loadmovies();
  }

  loadmovies() async {
    TMDB tmdbWithCustomLogs = TMDB(
      ApiKeys(apiKey, readaccessToken),
      logConfig: ConfigLogger(showLogs: true, showErrorLogs: true),
    );
    Map treandingresults = await tmdbWithCustomLogs.v3.trending.getTrending();
    Map topratedresults = await tmdbWithCustomLogs.v3.movies.getTopRated();
    Map tvgresults = await tmdbWithCustomLogs.v3.tv.getPopular();

    setState(() {
      trendingMovies = treandingresults['results'];
      tv = tvgresults['results'];
      topRatedMovies = topratedresults['results'];
    });
    print("///////////////////////////////////");
    print(trendingMovies);
    print(tv);
    print(topRatedMovies);
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Textmodidfied(
          text: 'Move App ❤️‍🔥',
          color: Colors.white,
          size: 24,
        ),
      ),
      body: ListView(
        children: [
          TV(tv: tv),
          TrendingMovies(trending: trendingMovies),
          Toprated(toprated: topRatedMovies),
        ],
      ),
    );
  }
}
