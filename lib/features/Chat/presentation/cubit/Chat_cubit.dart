import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/features/Chat/domain/repos/chat_repo.dart';
import 'package:kemetvision/features/Chat/presentation/cubit/chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo chatRepo;

  ChatCubit({required this.chatRepo}) : super(ChatInitial());

  Future<void> sendMessage(String question) async {
    emit(ChatLoading());
    final result = await chatRepo.sendMessage(question);
    result.fold(
      (failure) => emit(ChatError(failure.message)),
      (response) => emit(ChatSuccess(response)),
    );
  }

  Future<void> sendImageMessage(String imagePath, String question) async {
    emit(ChatLoading());
    final result = await chatRepo.sendImageMessage(imagePath, question);
    result.fold(
      (failure) => emit(ChatError(failure.message)),
      (response) => emit(ChatSuccess(response)),
    );
  }
}
