

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app/data/model/task_model.dart';
import 'package:task_manager_app/data/model/task_status_count_model.dart';

import '../data/model/api_response.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';

class TaskProvider extends ChangeNotifier{
  bool isloading = false;
  void setLoading(bool value){
    isloading = value;
    notifyListeners();
  }
List <TaskStatusCountModel> taskCountList = [];
List <TaskModel> newTask = [];
List <TaskModel> progressTask = [];
List <TaskModel> completeTask = [];
List <TaskModel> cancelledTask = [];

Future<void> getAllTaskCount() async {

  setLoading(true);

  final ApiResponse response = await ApiCaller.getRequest(url: TMUrls.getTaskCountURL);

  List<TaskStatusCountModel> taskC = [];



  if(response.isSuccess) {
    for (Map<String, dynamic>jsonData in (response.responseData['data'])) {
      taskC.add(TaskStatusCountModel.fromJson(jsonData));
    }

    taskC.removeWhere((e) => e.sId == null);

    taskCountList = taskC;
    setLoading(false);
  }
}

Future<void>getTaskByStatus(String status) async {
  final ApiResponse response = await ApiCaller.getRequest(
      url: TMUrls.getTaskByStatusURL(status));

  List<TaskModel> task = [];


  if (response.isSuccess) {
    for (Map<String, dynamic>jsonData in (response.responseData['data'])) {
      task.add(TaskModel.fromJson(jsonData));
    }
  }
  updateTaskList(status, task);
  setLoading(false);
}


  Future<bool> deleteTask(String taskId) async {

  setLoading(true);

    final ApiResponse response = await ApiCaller.getRequest(url: TMUrls.deleteTaskURL(taskId));
    setLoading(false);



    if(response.isSuccess){
      return true;

    }else{
      return false;

    }

  }


  Future<bool> changeTaskStatus(String taskId, String Status) async {
  setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(url: TMUrls.updateTaskStatusURL(taskId,Status));
  setLoading(false);


    if(response.isSuccess){
    return true;

    }else{

    return false;
    }


  }


void updateTaskList(String status, List<TaskModel>taskList){
  switch(status){
    case 'New':
      newTask = taskList;
      break;
    case 'Progress':
      progressTask = taskList;
      break;
    case 'Completed':
      completeTask = taskList;
      break;
    case 'Cancelled':
      cancelledTask = taskList;
      break;
  }
  notifyListeners();
}

  Future <bool> createNewTask(String title, String description) async {
  setLoading(true);
    final ApiResponse response = await ApiCaller.PostRequest(url: TMUrls.CreateTaskURL,
        body: {
          "title": title,
          "description": description,
          "status":"New"
        }
    );
    setLoading(false);

    if(response.isSuccess){
    return true;

    }else{

    return false;
    }
  }




}