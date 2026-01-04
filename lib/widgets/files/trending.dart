import 'package:flutter/material.dart';
import 'package:moveapp/discription.dart';
import 'package:moveapp/utils/text.dart';

class TrendingMovies extends StatelessWidget {
  const TrendingMovies({super.key, required this.trending});
  final List trending;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Textmodidfied(text: 'Trending Movies', color: Colors.white, size: 15),
          Container(
            height: 270,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Discription(
                          name: trending[index]['title'] ?? 'Loading',
                          description: trending[index]['overview'],
                          bannerurl:
                              'https://image.tmdb.org/t/p/w500/' +
                              trending[index]['backdrop_path'],
                          posterurl:
                              'https://image.tmdb.org/t/p/w500/' +
                              trending[index]['poster_path'],
                          vote: trending[index]['vote_average'].toString(),
                          launchon: trending[index]['release_date'],
                        ),
                      ),
                    );
                  },
                  child: trending[index]['original_title'] != null
                      ? Container(
                          width: 140,
                          child: Column(
                            children: [
                              SizedBox(height: 10),
                              Container(
                                height: 200,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      'https://image.tmdb.org/t/p/w500/' +
                                          trending[index]['poster_path'],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Container(
                                child: Textmodidfied(
                                  text:
                                      trending[index]['original_title'] ??
                                      'Loading',
                                  size: 10,
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(),
                );
              },
              itemCount: trending.length,
            ),
          ),
        ],
      ),
    );
  }
}
