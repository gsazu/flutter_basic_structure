import 'package:flutter_basic_prac/app/modules/details/details_binding.dart';
import 'package:flutter_basic_prac/app/modules/details/details_page.dart';
import 'package:flutter_basic_prac/app/modules/home/home_binding.dart';
import 'package:flutter_basic_prac/app/modules/home/home_page.dart';

import 'app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding()
    ),
    GetPage(
        name: Routes.DETAILS,
        page: () => const DetailsPage(),
        binding: DetailsBinding()
    ),
  ];
}