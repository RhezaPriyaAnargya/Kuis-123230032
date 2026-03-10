import 'package:_123230032_kuis/model.dart/newsmodel.dart';
import 'package:_123230032_kuis/screen/detail_page.dart';
import 'package:_123230032_kuis/screen/login_page.dart';
import 'package:_123230032_kuis/screen/profile_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Set<int> addedNews = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('News APP'),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.people, color: Colors.grey),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: widget.username),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.logout, color: Colors.grey),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: dummyNews.length,
                itemBuilder: (context, index) {
                  final news = dummyNews[index];

                  final isAdded = addedNews.contains(index);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(news: news),
                        ),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(8),
                            child: Image.network(
                              news.image,
                              width: 80,
                              height: 150,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    width: 80,
                                    height: 150,
                                    color: Colors.grey,
                                    child: Icon(Icons.broken_image),
                                  ),
                            ),
                          ),

                          SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Title(
                                  color: Colors.black,
                                  child: Text(
                                    news.title,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),

                                // ElevatedButton(
                                //   onPressed: () {
                                //     setState(() {
                                //       if (isAdded) {
                                //         addedNews.remove(index);
                                //       } else {
                                //         addedNews.add(index);
                                //       }
                                //     });
                                //   },
                                //   style: ElevatedButton.styleFrom(
                                //     backgroundColor: isAdded
                                //         ? Colors.blue
                                //         : Colors.white,
                                //     foregroundColor: isAdded
                                //         ? Colors.white
                                //         : Colors.black,
                                //     side: BorderSide(
                                //       color: isAdded
                                //           ? Colors.blue
                                //           : Colors.grey,
                                //     ),
                                //   ),
                                //   child: IconButton(
                                //     onPressed: () {},
                                //     icon: Icon(
                                //       Icons.favorite,
                                //       color: Colors.red,
                                //     ),
                                //   ),
                                // ),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          if (isAdded) {
                                            addedNews.remove(index);
                                          } else {
                                            addedNews.add(index);
                                          }
                                        });
                                      },
                                      icon: Icon(
                                        Icons.favorite,
                                        color: isAdded
                                            ? Colors.red
                                            : Colors.grey,
                                      ),
                                    ),
                                    Text(news.likes.toString()),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
