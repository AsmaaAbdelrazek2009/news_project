import 'package:flutter/material.dart';
import 'package:news_project/Extentions/AppExtentions.dart';

import '../../../../API/API_Manager.dart';
import '../../../../Models/Articles_response.dart';
import '../../../../Models/Sources_response.dart';
import '../../../../Widgets/CardDetails.dart';

class Newslist extends StatelessWidget {
  final Sourcee source;
  const Newslist({super.key, required this.source});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: ApiManager.loadArticles(source.id!), builder: (context, snapshot){
          if(snapshot.hasError){
            return Text("Error");
            }
          else if(snapshot.hasData) {
            List<Article> articles = snapshot.data!;
            return buildListView(articles);
          }
          else
            {
              return Center(child: CircularProgressIndicator());
            }
        });


  }

  buildListView(List<Article> articles)
  {
   return ListView.builder(

       itemCount:articles.length,
       itemBuilder: (context,index){
         var article = articles[index];
     return Padding(
       padding: const EdgeInsets.all(16.0),
       child: InkWell(
         onTap: ()
         {
           newsDetails(context, article);
         },
         child: BuildCardDetails(article: article,isDialog: false,),
       ),
     );
       });
  }

   newsDetails(BuildContext context, Article article) {

       Navigator.of(context).push(
         PageRouteBuilder(
           opaque: false,
           barrierDismissible: true,
           barrierColor: Colors.black54,
           pageBuilder: (context, _, __) {
             return Center(
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 20),
                 child: Material(
                   // color: Colors.transparent,
                   child: BuildCardDetails(article: article, isDialog: true),
                 ),
               ),
             );
           },
         ),
       );
     }
      
    //   showDialog(context: context, builder: (context)=>
    //     Dialog(
    //       child:
    //             BuildCardDetails(article: article, isDialog: true,),
    // ),
    // );
    


}

