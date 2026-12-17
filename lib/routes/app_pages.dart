import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../views/home_view.dart';
import '../views/detalhes_jogo_view.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<HomeController>(() => HomeController());
      }),
    ),
    GetPage(
      name: Routes.DETALHES_JOGO,
      page: () => const DetalhesJogoView(),
    ),
  ];
}
