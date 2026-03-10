import 'package:_123230032_kuis/model.dart/newsmodel.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final NewsModel news;

  const DetailPage({super.key, required this.news});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isJumlahNegative = false;
  int totalHarga = 0;
  final Set<String> addedNews = {};

  @override
  Widget build(BuildContext context) {
    final isAdded = addedNews.contains(widget.news.id);

    return Scaffold(
      appBar: AppBar(title: Text("News Detail")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              widget.news.image,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: double.infinity,
                height: 400,
                color: Colors.grey,
                child: const Icon(
                  Icons.broken_image,
                  size: 50,
                  color: Colors.white,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.news.title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    widget.news.description,
                    style: const TextStyle(fontSize: 15),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (isAdded) {
                              addedNews.remove(widget.news.id);
                              
                            } else {
                              addedNews.add(widget.news.id);
                            }
                          });
                        },
                        icon: Icon(
                          Icons.favorite,
                          color: isAdded ? Colors.red : Colors.grey,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 3),
                        child: Text(widget.news.likes.toString() ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
