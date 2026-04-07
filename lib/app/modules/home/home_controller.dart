import 'package:flutter_basic_prac/app/data/models/Todo.dart';
import 'package:flutter_basic_prac/app/data/providers/api_provider.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final todos = <Todo>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTodos();
  }


  Future<void> fetchTodos() async {
    try {
      isLoading(true);
      final response = await ApiProvider.publicDio.get('/todos');

      if(response.statusCode == 200) {
        final List<dynamic> data = response.data;
        todos.assignAll(data.map((json) => Todo.fromJson(json)).toList());
        errorMessage('');
      } else {
        errorMessage('Failed to fetch data, Please try again');
      }
    } catch (e) {
      errorMessage('An unexpected Error occurred, please try again');
    } finally {
      isLoading(false);
    }
  }
}