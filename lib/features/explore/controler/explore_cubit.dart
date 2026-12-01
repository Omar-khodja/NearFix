import 'package:fixnear/features/explore/controler/explore_cubit_state.dart';
import 'package:fixnear/features/explore/service/explore_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreCubit extends Cubit<ExploreCubitState> {
  final ExploreService exploreService;
  ExploreCubit({required this.exploreService}) : super(const ExploreInitial());
  Future<void> getCurrentLocation() async {
    final result = await exploreService.getCurrentLocation();
    result.fold(
      ifLeft: (error) => emit(ExploreErrorState(errorMessage: error)),
      ifRight: (location) => emit(ExploreHaveLocationsState(currentLocation: location)),
    );
  }
}
