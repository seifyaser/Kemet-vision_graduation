import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:kemetvision/features/Home/domain/repositories/home_repo.dart';
import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';

part 'get_instructions_state.dart';

class GetInstructionsCubit extends Cubit<GetInstructionsState> {
  final HomeRepo homeRepo;

  GetInstructionsCubit({required this.homeRepo})
      : super(GetInstructionsInitial());

  Future<void> getInstructions() async {
    emit(GetInstructionsLoading());

    final result = await homeRepo.getInstructions();

    if (isClosed) return;

    result.fold(
      (failure) => emit(GetInstructionsError(failure.message)),
      (instructions) => emit(GetInstructionsSuccess(instructions)),
    );
  }
}
