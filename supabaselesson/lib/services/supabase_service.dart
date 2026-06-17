import '../models/task.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TaskService{
  final SupabaseClient supabase = Supabase.instance.client;
  static const String tablename = 'tasks';
  //Read Data
  Future<List<Task>> getTask() async{
    final response = await supabase.from(tablename).select();
    return response.map((json)=> Task.fromJson(json)).toList();
  }
  //Create Data
  Future<void> addTask(String title, String description) async{
    try{
      await supabase.from(tablename).insert({
        'title': title,
        'description': description
      });
    }catch(error){
      print('Error adding task: $error');
    }
  }
  //Delete Data
  Future<void> deleteTask(String id) async{
    return supabase.from(tablename).delete().eq('id', id);
  }
  
  //Update Data
  Future<void> updateTask(String id, String title, String description){
    return supabase.from(tablename).update({
      'title': title,
      'description': description
    }).eq('id', id);
  }

  //Data get with id
  Future<List<Task>> getTaskId(String id) async{
    final response = await supabase.from(tablename).select().eq('id', id);
    return response.map((json)=> Task.fromJson(json)).toList();
  }
}


