import 'package:flutter_basic_prac/app/data/models/Todo.dart';
import 'package:flutter_basic_prac/app/data/providers/api_provider.dart';
import 'package:get/get.dart';

class DetailsController extends GetxController {
  final isLoading = false.obs;
  final todo = Rxn<Todo>();
  final errorMessage = '.'.obs;
  final id = RxnInt();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if(args != null &&  args['id'] != null) {
      id(args['id']);
      print('id is : $id');
      getTodoData(args['id']);
    } else {
      isLoading(false);
      errorMessage('No Id Provided');
    }
  }

  Future<void> getTodoData(int id) async {
    try {
      isLoading(true);
      final response = await ApiProvider.publicDio.get('/todos/$id');

      if(response.statusCode == 200) {
        todo.value = Todo.fromJson(response.data);
        errorMessage('');
      } else {
        errorMessage('Please try again');
      }
    } catch (e) {
      errorMessage('Please try again');
    } finally {
      isLoading(false);
    }
  }
}