import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ApiService _apiService = ApiService();

  ProductsCubit() : super(ProductsInitial());

  Future<void> fetchProducts() async {
    emit(ProductsLoading());
    try {
      final products = await _apiService.fetchProducts();
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}
