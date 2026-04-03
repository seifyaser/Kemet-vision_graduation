import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/features/Mapping/domain/repos/Mapping_Repo.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/MappingSitesCubit/MappingSites_states.dart';

class MappingSitesCubit extends Cubit<MappingSitesState> {
  final MappingRepo mappingRepo;

  MappingSitesCubit(this.mappingRepo) : super(MappingSitesInitial());

  Future<void> getMappingSites() async {
    emit(MappingSitesLoading());

    final result = await mappingRepo.getFamousSites();

    result.fold(
      (failure) {
        emit(MappingSitesFailure(failure.message));
      },
      (sites) {
        emit(MappingSitesSuccess(sites));
      },
    );
  }
}
