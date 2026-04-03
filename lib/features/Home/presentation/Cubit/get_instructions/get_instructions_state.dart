part of 'get_instructions_cubit.dart';

@immutable
sealed class GetInstructionsState {}

final class GetInstructionsInitial extends GetInstructionsState {}

final class GetInstructionsLoading extends GetInstructionsState {}

final class GetInstructionsSuccess extends GetInstructionsState {
  final List<HomeTouristPlaceInstructions> instructions;

  GetInstructionsSuccess(this.instructions);
}

final class GetInstructionsError extends GetInstructionsState {
  final String message;
  GetInstructionsError(this.message);
}
