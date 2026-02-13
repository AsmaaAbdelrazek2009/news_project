import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Widgets/SearchWidget.dart';
import 'Tabs/News/NewsList.dart';
import '../../Providers/ThemeProvider.dart';
import '../../utilites/AppColors.dart';
import '../../utilites/AppTextStyles.dart';
import 'Tabs/News/AppTabs.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {

  late Themeprovider themeProvider;
  @override
  Widget build(BuildContext context) {
    themeProvider=Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("General"),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:8.0),
            child: InkWell(
                onTap: (){
                  showSearch(
                    context: context,
                    delegate: NewsSearchDelegate(),
                  );
                },
                child: Icon(Icons.search)),
          ),
        ],
      ),
        body:
        Apptabs(),
      drawer: buildDrawar(),

    );
  }

   buildDrawar() => Drawer(
     backgroundColor: AppColors.black,
     child: Container(
         child: Column(
       children: [
         Container(
           height: MediaQuery.of(context).size.height*.2,
           width: double.infinity,
           decoration: BoxDecoration(
             color: AppColors.white,
           ),
           child: Padding(
             padding: const EdgeInsets.symmetric(vertical: 65.0),
             child: Text("New App",style: AppTextStyles.black24W700Mediam,textAlign: TextAlign.center,),
           ),
         ),
          SizedBox(height:16),
         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 8.0),
           child: Row(
             children: [
               Icon(Icons.home_filled,color:AppColors.white),
               SizedBox(width:8),
               Text("Go to Home",style:AppTextStyles.white20W700Mediam),
             ],
           ),
         ),
         SizedBox(height:24),
         Divider(color: AppColors.white,indent: 20,endIndent: 20,thickness: 1.5 ,),
         SizedBox(height:24),

         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 8.0),
           child: Row(
             children: [
               Icon(Icons.format_paint,color:AppColors.white),
               SizedBox(width:8),
               Text("Theme",style:AppTextStyles.white20W700Mediam),

             ],
           ),

         ),
         SizedBox(height:8),

         Padding(
         padding: const EdgeInsets.symmetric(horizontal: 16.0),
         child: Container(
           decoration: BoxDecoration(
             border: Border.all(color: AppColors.white),
             borderRadius: BorderRadius.circular(16)
           ),
             child: DropdownButton<ThemeMode>(
                 value:themeProvider.CurrentThemeMode,
                 items:[
               DropdownMenuItem(value:ThemeMode.dark,child: Text("Dark")),
               DropdownMenuItem(value:ThemeMode.light,child: Text("Light")),
             ],
                 padding:EdgeInsets.symmetric(horizontal: 8),
                 isExpanded: true,
                 style: AppTextStyles.white20W700Mediam,
                 dropdownColor: AppColors.black,
                 onChanged: (value){
                   if(value!=null)
                   themeProvider.changeThemeMode(value);
                 }),
           ),
       ),
       ],
     )),
   );
}
