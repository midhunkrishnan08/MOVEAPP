import 'package:flutter/material.dart';
import 'package:moveapp/discription.dart';
import 'package:moveapp/utils/text.dart';

class TV extends StatelessWidget {
  const TV({super.key, required this.tv});
  final List tv;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Textmodidfied(
            text: 'Trending TV Shows',
            color: Colors.white,
            size: 15,
          ),
          Container(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Discription(
                          name: tv[index]['original_name'] ?? 'Loading',
                          description: tv[index]['overview'],
                          bannerurl:
                              'https://image.tmdb.org/t/p/w500/' +
                              tv[index]['backdrop_path'],
                          posterurl:
                              'https://image.tmdb.org/t/p/w500/' +
                              tv[index]['poster_path'],
                          vote: tv[index]['vote_average'].toString(),
                          launchon: tv[index]['first_air_date'],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.only(right: 10),
                    width: 300,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Container(
                            padding: EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  'https://image.tmdb.org/t/p/w500/' +
                                      tv[index]['poster_path'],
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Container(
                          child: Textmodidfied(
                            text: tv[index]['original_name'] ?? 'Loading',
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: tv.length,
            ),
          ),
        ],
      ),
    );
  }
}
