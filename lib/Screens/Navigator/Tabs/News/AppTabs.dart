import 'package:flutter/material.dart';

import '../../../../API/API_Manager.dart';
import '../../../../Models/Sources_response.dart';
import 'NewsList.dart';

class Apptabs extends StatelessWidget {
  const Apptabs({super.key});

  @override
  Widget build(BuildContext context) {
    return
      FutureBuilder(
          future: ApiManager.loadSources(), builder: (context, snapshot) {
        if (snapshot.hasError)
          return Text("Error");

        else if (snapshot.hasData) {
          return buildTabsList(snapshot.data!);
        }
        else{
          return CircularProgressIndicator();
          }
      });
  }

  Widget buildTabsList(List<Sourcee> sources) {
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabs: sources.map((source) {
              return Tab(
                child: Text(
                  source.name ?? "",
                  style: TextStyle(color: Colors.black),
                ),
              );
            }).toList(),
          ),

           Expanded(
            child: TabBarView(children: sources.map((source) {
              return Newslist(source: source,);
            }).toList(),),
          ),
        ],
      ),
    );
  }
}
