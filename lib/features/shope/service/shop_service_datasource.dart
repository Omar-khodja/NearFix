import 'package:dart_either/dart_either.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';

abstract class ShopeServiceDatasource {
  Future<Either<String, String>> addToServiceMenu(
    ServiceMenuModel item,
  );
  Future<Either<String, List<ServiceMenuModel>>> featchServiceMenu();
}
