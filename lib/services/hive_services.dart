import 'package:hive/hive.dart';

class HiveServices {
  static Box get _box => Hive.box('mybox');


 static void addentry({
  required String title,
  required String content,
  required int mood,
  required DateTime date,
 }){
      _box.add({
        'title':title,
        'content':content,
        'mood':mood,
        'date':date,
      });
 }

static List<Map<String,dynamic>> getallentry(){
    List<Map<String,dynamic>> entries=[];

    for(var i in _box.values){
      entries.add(Map<String,dynamic>.from(i));
    }

    return entries;

}

static void deleteentry(int key){
    _box.delete(key);
    getallentry();
}

}