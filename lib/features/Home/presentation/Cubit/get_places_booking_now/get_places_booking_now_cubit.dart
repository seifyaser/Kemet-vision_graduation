import 'package:bloc/bloc.dart';

import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';
import 'package:kemetvision/features/Home/domain/repositories/home_repo.dart';
import 'package:meta/meta.dart';

part 'get_places_booking_now_state.dart';

class GetPlacesBookingNowCubit extends Cubit<GetPlacesBookingNowState> {
  final HomeRepo homeRepo;

  GetPlacesBookingNowCubit({required this.homeRepo})
      : super(GetPlacesBookingNowInitial());

  Future<void> getPlacesBookingNow() async {
    emit(GetPlacesBookingNowLoading());

    final result = await homeRepo.getPlacesBookingNow();

    if (isClosed) return;

    result.fold(
      (failure) {
        print(" ERROR FROM CUBIT: ${failure.message}");
        emit(GetPlacesBookingNowError(failure.message));
      },
      (places) {
        print(" SUCCESS ${places.length} ITEMS");
        emit(GetPlacesBookingNowSuccess(places));
      },
    );
  }
}
