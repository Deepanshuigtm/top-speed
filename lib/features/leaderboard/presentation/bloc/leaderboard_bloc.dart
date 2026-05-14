import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_leaderboard.dart';
import 'leaderboard_event.dart';
import 'leaderboard_state.dart';

class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  final GetLeaderboard _getLeaderboard;

  LeaderboardBloc(this._getLeaderboard) : super(const LeaderboardInitial()) {
    on<FetchLeaderboard>(_onFetchLeaderboard);
  }

  Future<void> _onFetchLeaderboard(
    FetchLeaderboard event,
    Emitter<LeaderboardState> emit,
  ) async {
    emit(const LeaderboardLoading());
    final result = await _getLeaderboard();
    result.fold(
      (failure) => emit(LeaderboardError(failure.toString())),
      (entries) => emit(LeaderboardLoaded(entries)),
    );
  }
}
