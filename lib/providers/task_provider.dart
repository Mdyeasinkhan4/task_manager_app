

import 'package:flutter/cupertino.dart';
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


}