import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/database/database_helper.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/models/product_model.dart';
import 'package:mahmoud_abdelaziz_flutter_task/logic/cubits/products/product_state.dart';


class ProductsCubit extends Cubit<ProductsState> {
  final DatabaseHelper _databaseHelper;

  ProductsCubit(this._databaseHelper) : super(ProductsInitial());

  Future<void> loadProducts({String? category}) async {
    try {
      emit(ProductsLoading());
      final products = await _databaseHelper.getProducts(category: category);
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> toggleFavorite(Product product) async {
    try {
      final newFavoriteStatus = !product.isFavorite;
      await _databaseHelper.toggleFavorite(product.id!, newFavoriteStatus);
      
      if (state is ProductsLoaded) {
        final currentProducts = (state as ProductsLoaded).products;
        final updatedProducts = currentProducts.map((p) {
          if (p.id == product.id) {
            return p.copyWith(isFavorite: newFavoriteStatus);
          }
          return p;
        }).toList();
        emit(ProductsLoaded(updatedProducts));
      }
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}