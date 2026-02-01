import 'package:diary_app_hive/services/hive_services.dart';
import 'package:flutter/material.dart';

class ScreenNewnote extends StatefulWidget {
  const ScreenNewnote({super.key});

  @override
  State<ScreenNewnote> createState() => _ScreenNewnoteState();
}

class _ScreenNewnoteState extends State<ScreenNewnote> {
  final formkey=GlobalKey<FormState>();
  int moodvalue=-1;
  final TextEditingController titlecontroller=TextEditingController();
  final TextEditingController contentcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[100],
      appBar: AppBar(
        backgroundColor: Colors.orange[100],
        title: Text('New entry'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: formkey,
              child: Column(
                  children: [
                    //SizedBox(height: 10,),
                    Row(
                          children: List.generate(3, (index){
                            return
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 70,
                                width: 80
                                ,
                                child: ElevatedButton(onPressed: (){
                                  setState(() {
                                    moodvalue=index;
                                  });
                                }, 
                                child: Text(index==0? '😐':index==1? '😃':'☹️'),
                                style: ElevatedButton.styleFrom(
                                  
                                  backgroundColor: index==moodvalue? Colors.orange[500] : Colors.orange[200],
                                  elevation: index==moodvalue? 10:0
                                ),
                                ),
                              ),
                            );
                          })
                    ),
                    SizedBox(height: 50,),
                    TextFormField(
                      controller: titlecontroller,
                      decoration: InputDecoration(
                        hintText: 'Give your entry a title',
                      ),
                      validator: (value) {
                        if(value==null||value.isEmpty){
                            return 'cannot be empty';
                        }
                        else{
                          return null;
                        }
                      },
                    ),
                  SizedBox(height: 90,),
                    TextFormField(
                      controller: contentcontroller,
                      maxLines: 15,
                      decoration: InputDecoration(
                      
                        hintText: 'Type your content here',
                         border: OutlineInputBorder(),
                         
                      ),
                      validator: (value) {
                        if(value==null||value.isEmpty){
                            return 'cannot be empty';
                        }
                        else{
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: 70,),                 
                    SizedBox(
                      height: 50,
                      width: 100,
                      child: ElevatedButton(onPressed: (){
                        
                        if(formkey.currentState!.validate()){
                          HiveServices.addentry(title: titlecontroller.text, content: contentcontroller.text, mood: moodvalue.toInt(), date: DateTime.now());
                         Navigator.pop(context);
                        
                        }
                      }, 
                      style: ElevatedButton.styleFrom(backgroundColor:Colors.orange[300],),
                      child: Icon(Icons.check)),
                    ),
                    SizedBox(
                      height: 50,
                    )
                  ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}