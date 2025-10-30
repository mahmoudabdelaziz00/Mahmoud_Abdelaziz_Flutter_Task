import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/database/database_helper.dart';
import 'package:mahmoud_abdelaziz_flutter_task/logic/cubits/package/package_state.dart';


class PackagesCubit extends Cubit<PackagesState> {
  final DatabaseHelper _databaseHelper;

  PackagesCubit(this._databaseHelper) : super(PackagesInitial());

  Future<void> loadPackages() async {
    try {
      emit(PackagesLoading());
      final packages = await _databaseHelper.getPackages();
      emit(PackagesLoaded(packages));
    } catch (e) {
      emit(PackagesError(e.toString()));
    }
  }
}