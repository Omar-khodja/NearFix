import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';

class ShopeService implements ShopeServiceDatasource {
  new({
    required this.errorHandler,
    required this.firebaseFirestore,
    required this.auth,
  });
  final FirebaseFirestore firebaseFirestore;
  final FirebaseErrorHandler errorHandler;
  final FirebaseAuth auth;
  @override
  Future<Either<String, String>> addToServiceMenu(ServiceMenuModel item) async {
    try {
      final userId = auth.currentUser?.uid;
      await firebaseFirestore
          .collection("ServiceMenu")
          .doc(userId)
          .collection("Menu")
          .add({
            "ModelName": item.modelName,
            "Price": item.price,
            "Category": item.category.label,
          });
      return const Right("Added Successfully");
    } catch (e) {
      return Left(errorHandler.handleExeptions(e));
    }
  }

  @override
  Future<Either<String, List<ServiceMenuModel>>> featchServiceMenu() async {
    try {
      final userId = auth.currentUser?.uid;

      final response = await firebaseFirestore
          .collection("ServiceMenu")
          .doc(userId)
          .collection("Menu")
          .get();
      final List<ServiceMenuModel> services = response.docs
          .map((item) => ServiceMenuModel.fromJson(item.data()))
          .toList();

      return Right(services);
    } catch (e) {
      return Left(errorHandler.handleExeptions(e));
    }
  }
}
