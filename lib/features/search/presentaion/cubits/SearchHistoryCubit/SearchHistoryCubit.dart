import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/features/search/data/repositories/Search_repo_impl.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryState.dart';


class SearchHistoryCubit extends Cubit<SearchHistoryState> {
  final SearchRepo repo;

  SearchHistoryCubit(this.repo) : super(SearchHistoryInitial());

  Future<void> loadHistory() async {
    emit(SearchHistoryLoading());
    final result = await repo.getSearchHistory();
    if (isClosed) return;
    result.fold(
      (_) => emit(SearchHistoryLoaded([])),
      (history) => emit(SearchHistoryLoaded(history)),
    );
  }

  Future<void> addQuery(String query) async {
    await repo.saveSearchQuery(query);
    if (isClosed) return;
    await loadHistory();
  }

  Future<void> clear() async {
    await repo.clearSearchHistory();
    if (isClosed) return;
    emit(SearchHistoryLoaded([]));
  }
}
