import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_basic_prac/app/modules/home/home_controller.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todos App'),
        centerTitle: true ,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if(!controller.isLoading.value && controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              children: [
                Text(controller.errorMessage.value,
                style: TextStyle(
                  fontSize: 16,
                ),),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(onPressed: () {
                  controller.fetchTodos();
                }, child: Text('Try Again'))
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.todos.length
        ,itemBuilder: (context, index) {
           final todo = controller.todos[index];
           return GestureDetector(
             onTap: () {
               Get.toNamed(Routes.DETAILS, arguments: {'id': todo.id});
             },
             child: Container(
               width: double.infinity,
               margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
               padding: EdgeInsets.all(20),
               decoration: BoxDecoration(
                 color: Colors.cyan.shade50,
                 borderRadius: BorderRadius.circular(20),
                 boxShadow: [
                   BoxShadow(
                     color: Colors.black12,
                     blurRadius: 4,
                     spreadRadius: 2,
                   )
                 ]
               ),
               child: Row(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   CircleAvatar(
                     radius: 20,
                     backgroundColor: todo.completed ? Colors.lightGreen : Colors.yellowAccent,
                     child: Center(
                       child: Icon(todo.completed ? Icons.done : Icons.pending_outlined, color: Colors.black, size: 18,),
                     ),
                   ),

                   SizedBox(width: 10,),
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(todo.title,
                         style: TextStyle(
                           fontSize: 16,
                           fontWeight: FontWeight.bold,
                         ),),
                         SizedBox(height: 6,),
                         Text('ID: ${todo.id}',
                           style: TextStyle(
                             fontSize: 12,
                           ),)
                       ],
                     ),
                   )
                 ],
               ),
             ),
           );
        });

      }),
    );
  }
  
}