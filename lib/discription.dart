import 'package:flutter/material.dart';
import 'package:moveapp/utils/text.dart';

class Discription extends StatelessWidget {
  const Discription({
    super.key,
    required this.name,
    required this.description,
    required this.bannerurl,
    required this.posterurl,
    required this.vote,
    required this.launchon,
  });

  final String name;
  final String description;
  final String bannerurl;
  final String posterurl;
  final String vote;
  final String launchon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        child: ListView(
          children: [
            Container(
              height: 250,
              child: Stack(
                children: [
                  Positioned(
                    child: Container(
                      height: 250,
                      width: MediaQuery.of(context).size.width,
                      child: Image.network(
                        bannerurl != null ? bannerurl : '',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    child: Textmodidfied(
                      text: '⭐ Average Rating - ' + vote,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Textmodidfied(text: name != null ? name : 'Loading...', size: 20),
            SizedBox(height: 15),
            Textmodidfied(text: description, size: 15),
            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
