import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_home_data.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeData _getHomeData;

  HomeBloc(this._getHomeData) : super(const HomeInitial()) {
    on<FetchHomeData>(_onFetchHomeData);
  }

  Future<void> _onFetchHomeData(
    FetchHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    final result = await _getHomeData();
    result.fold(
      (failure) => emit(HomeError(failure.toString())),
      (items) => emit(HomeLoaded(items)),
    );
  }
}
