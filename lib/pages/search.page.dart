import 'package:flutter/material.dart';
import 'package:provider/provider.dart' show Consumer;
import 'package:yb_news/components/news.dart';
import 'package:yb_news/providers/news.provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController searchController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (BuildContext context, news, Widget? child) {
        return Scaffold(
          appBar: AppBar(title: Text('Cari Berita')),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: searchController,
                          decoration: const InputDecoration(
                            hintText: 'Cari Berita',
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          news.search(searchController.text);
                        },
                        icon: const Icon(Icons.send),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.0),
                  news.isDataEmpty ? SizedBox() :
                  news.isLoadingSearch
                      ? Center(child: CircularProgressIndicator())
                      : Column(
                          children: [
                            ...news.reseSearch!.articles!.map(
                              (e) => News(
                                title: e.title ?? "",
                                image: e.urlToImage ?? "",
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
