import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/features/DiscoverPage/data/repos/discover_repo_impl.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Cubit/discoverPlaces_states.dart';

class DiscoverCubit extends Cubit<DiscoverPlacesState> {
  final DiscoverRepoImpl discoverRepo;

  DiscoverCubit({required this.discoverRepo}) : super(DiscoverPlacesInitial());

  Future<void> getPlacesByCategory(String category) async {
    emit(DiscoverPlacesLoading());

    final result = await discoverRepo.getCategoryPlaces(category);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(DiscoverPlacesError(failure.message));
      },
      (data) {
        final (places, isOffline) = data;
        if (places.isEmpty) {
          emit(DiscoverPlacesEmpty());
        } else {
          emit(DiscoverPlacesSuccess(places, isOffline: isOffline));
        }
      },
    );
  }
}
