import 'package:flutter/material.dart';
import 'package:moveapp/discription.dart';
import 'package:moveapp/utils/text.dart';

class Toprated extends StatelessWidget {
  const Toprated({super.key, required this.toprated});
  final List toprated;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Textmodidfied(
            text: 'Top Rated Movies',
            color: Colors.white,
            size: 15,
          ),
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
                          name: toprated[index]['title'] ?? 'Loading',
                          description: toprated[index]['overview'],
                          bannerurl:
                              'https://image.tmdb.org/t/p/w500/' +
                              toprated[index]['backdrop_path'],
                          posterurl:
                              'https://image.tmdb.org/t/p/w500/' +
                              toprated[index]['poster_path'],
                          vote: toprated[index]['vote_average'].toString(),
                          launchon: toprated[index]['release_date'],
                        ),
                      ),
                    );
                  },
                  child: Container(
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
                                    toprated[index]['poster_path'],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          child: Textmodidfied(
                            text:
                                toprated[index]['original_title'] ?? 'Loading',
                            size: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: toprated.length,
            ),
          ),
        ],
      ),
    );
  }
}
