import 'package:flutter/material.dart';
import '../Models/Articles_response.dart'; // اتأكدي من المسار صح
import '../Widgets/CardDetails.dart'; // الـ Widget اللي عملناه سوا

class NewsSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(onPressed: () => query = "", icon: Icon(Icons.clear))
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () => close(context, null),
        icon: Icon(Icons.arrow_back));
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildSearchData();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return query.isEmpty
        ? Center(child: Text("Search for news articles..."))
        : buildSearchData();
  }

  Widget buildSearchData() {
    return FutureBuilder<List<Article>>(
      future: ArticleResponse.searchArticle(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error loading results"));
        }
        var articles = snapshot.data ?? [];
        return ListView.builder(
          itemCount: articles.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: BuildCardDetails(article: articles[index], isDialog: false),
            );
          },
        );
      },
    );
  }
}