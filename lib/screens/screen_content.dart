import 'package:flutter/material.dart';

class ScreenContent extends StatelessWidget {
  final Map<String,dynamic> entry;
  const ScreenContent({super.key, required this.entry});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[100],
      appBar: AppBar(
        backgroundColor: Colors.orange[100],
        title: Padding(
          padding: const EdgeInsets.only(top: 35),
          child: Text("${entry['date'].day}/${entry['date'].month}/${entry['date'].year}\n",style: TextStyle(fontSize: 25),),
        ),
      ),
        body: SafeArea(child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                 Text(entry['mood']==0? "😐" : entry['mood']==1? "☹️":"😃",style: TextStyle(fontSize: 30),),
                
               Text(entry['title'],style: TextStyle(fontSize: 30),),
                 Text("${entry['date'].day}/${entry['date'].month}/${entry['date'].year}\n"),
                Text(entry['content'],style: TextStyle(fontSize: 25),)
              ],
            ),
          ),
        )),
    );
  }
}