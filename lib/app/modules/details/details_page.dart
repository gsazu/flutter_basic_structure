import 'package:flutter/material.dart';
import 'package:flutter_basic_prac/app/modules/details/details_controller.dart';
import 'package:get/get.dart';

class DetailsPage extends GetView<DetailsController> {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo Detail'),
        centerTitle: true,
      ),
      body: Obx(() {
        if(controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(!controller.isLoading.value && controller.errorMessage.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                  ),

                  if(controller.errorMessage.value != 'No Id Provided') ...[
                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: () {
                      controller.getTodoData(controller.id.value!);
                    }, child: Text(
                      'Try Again'
                    ))
                  ],
                ],
              ),
            ),
          );
        }
        
        return Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  spreadRadius: 2,
                )
              ]
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Title:'),
                  SizedBox(width: 10,),
                  Expanded(child: Text(controller.todo.value!.title))
                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('User Id:'),
                  SizedBox(width: 10,),
                  Expanded(child: Text(controller.todo.value!.userId.toString()))
                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Id:'),
                  SizedBox(width: 10,),
                  Expanded(child: Text(controller.todo.value!.id.toString()))
                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Completed:'),
                  SizedBox(width: 10,),
                  Expanded(child: Text(controller.todo.value!.completed.toString()))
                ],
              ),
            ],
          ),
        );

      }),
    );
  }
}