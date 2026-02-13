import 'package:flutter/material.dart';
import 'package:news_project/utilites/AppTextStyles.dart';

import '../Extentions/AppExtentions.dart';
import '../Models/Articles_response.dart';
import 'package:url_launcher/url_launcher.dart';
class BuildCardDetails extends StatelessWidget {
  const BuildCardDetails({
    super.key,
    required this.article,
    required this.isDialog,
  });
  final bool isDialog;
  final Article article;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.SecondaryColor ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Hero(
              tag: article.urlToImage??"",
                child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(20),
                    child: Image.network(article.urlToImage??"",height: MediaQuery.of(context).size.height*.23 ,width: double.infinity,)),
              ),


            SizedBox(height: 8,),
            Text(isDialog==true? article.content?? "":article.title??"",style:context.textTheme.labelLarge,maxLines: isDialog? 5:2, overflow: TextOverflow.ellipsis,),
            SizedBox(height: 8,),

            Row(
              children: [
                Text(article.author?? "",style: context.textTheme.bodySmall,),
                Spacer(),
                Text("15 minutes ago",style: context.textTheme.bodySmall,),
              ],
            ),
            SizedBox(height: 8,),
            isDialog==true?
            InkWell(
                onTap: () async{
                  if(article.url!=null)
                    {
                      final Uri url=Uri.parse(article.url!);
                      if(await canLaunchUrl(url))
                        {
                          await launchUrl(url,mode: LaunchMode.externalApplication);
                        }
                      else{
                        print("Error");
                      }

                    }

                },
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: context.SecondaryColor,
                    borderRadius: BorderRadius.circular(16)
                  ),
                  child: Center(child: Text("View full Article",style: AppTextStyles.white20W500Mediam,)),
                )):Container(),
          ],
        ),
      ),
    );
  }
}
