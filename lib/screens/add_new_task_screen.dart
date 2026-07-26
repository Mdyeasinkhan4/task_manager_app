import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/model/api_response.dart';
import '../data/service/api_caller.dart';
import '../providers/task_provider.dart';
import '../utils/urls.dart';

import '../widget/ScreenBG.dart';
import 'main_nav_screen.dart';
class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  Future<void> createTask() async {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    bool isSuccess = await taskProvider.createNewTask(
      titleController.text,
      descriptionController.text,
    );

    if (isSuccess) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavScreen()),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task added successfully!')),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to add task!')),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBG(child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 200,
            ),
            Text('Add New Task', style: Theme.of(context).textTheme.titleLarge,),
            SizedBox(height: 25,),
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                  hintText: 'Title'
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: descriptionController,
              maxLines: 6,
              decoration: InputDecoration(
                  hintText: 'Description'
              ),
            ),

            FilledButton(onPressed: (){
              createTask();
            }, child: Icon(Icons.arrow_circle_right_outlined, size: 25,)),





          ],
        ),
      ),
    ));
  }
}
