
import 'package:diary_app_hive/screens/screen_content.dart';
import 'package:diary_app_hive/screens/screen_newnote.dart';
import 'package:diary_app_hive/services/hive_services.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

class _ScreenHomeState extends State<ScreenHome> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.orange[100],
      appBar: AppBar(title: Text('My Diary',style: TextStyle(fontSize:30),),
      backgroundColor: Colors.orange[100]
,
     
      ),
      body: Center(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 10,),
            ValueListenableBuilder(valueListenable: Hive.box('mybox').listenable(), builder: (context,box, _) {
              final Entry=HiveServices.getallentry().reversed.toList();
             
             if(Entry.isEmpty) return Center(child: Text('No entries'));
             return Expanded(
               child: ListView.builder(
                
                itemCount: Entry.length,
                itemBuilder: (context,index){
                final entry=Entry[index];
                return 
                Padding(
                  padding: const EdgeInsets.only(left: 10,right: 10),
                  child: Card(
                    color: Colors.orange[200],
                    child: ListTile(
                          minTileHeight: 100,
                          onTap: () {
                           Navigator.of(context).push(MaterialPageRoute(builder: (context) => ScreenContent(entry: entry,),),);
                          },
                          
                          leading: Text(entry['mood']==0? "😐" : entry['mood']==1? "☹️":"😃",style:TextStyle(fontSize: 20),),
                          title: Text(entry['title'],style: TextStyle(fontWeight: FontWeight.bold),),
                          subtitle: Text("${entry['date'].day}/${entry['date'].month}/${entry['date'].year}"),
                          trailing: IconButton(onPressed: () {
                           final hiveindex=box.length - 1 -index;
                           final key=box.keyAt(hiveindex);
                            HiveServices.deleteentry( key);                    
                          }, 
                          icon: Icon(Icons.delete)),
                        ),
                  ),
                );
                
               }),
             );
            },),  
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: FloatingActionButton(onPressed: (){
                       Navigator.of(context).push(MaterialPageRoute(builder: (context) => ScreenNewnote(),),);
              },
              child: Icon(Icons.add),backgroundColor: Colors.orange[300],),
            )    
          ],
        ),
        
      ),
    );
  }
}