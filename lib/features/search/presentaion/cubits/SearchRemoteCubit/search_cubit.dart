import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/features/search/data/models/placeFilter.dart';
import 'package:kemetvision/features/search/data/repositories/Search_repo_impl.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryCubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepo searchRepo;
  final SearchHistoryCubit searchHistoryCubit;

  Timer? _debounce;

  SearchCubit({
    required this.searchRepo,
    required this.searchHistoryCubit,
  }) : super(SearchInitial());

  Future<void> search({
    required String query,
    PlaceFilter? filters,
  }) async {
    // cancel أي search قديم
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 400), () async {
      if (isClosed) return;

      final trimmedQuery = query.trim();

      if (trimmedQuery.isEmpty) {
        emit(SearchInitial());
        return;
      }

      emit(SearchLoading());

      final result = await searchRepo.getPlacesSearch(
        trimmedQuery,
        filters,
      );

      if (isClosed) return;

      result.fold(
        (failure) => emit(SearchError(failure.message)),
        (places) async {
      
          await searchHistoryCubit.addQuery(trimmedQuery);

          if (isClosed) return;

          if (places.isEmpty) {
            emit(SearchEmpty());
          } else {
            emit(SearchSuccess(places));
          }
        },
      );
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
