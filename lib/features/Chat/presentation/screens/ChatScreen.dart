import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kemetvision/core/services/service_locator.dart';
import 'package:kemetvision/features/Chat/domain/entities/chat_message.dart';
import 'package:kemetvision/features/Chat/presentation/cubit/chat_cubit.dart';
import 'package:kemetvision/features/Chat/presentation/cubit/chat_state.dart';
import 'package:kemetvision/features/Chat/presentation/widgets/ChatInputBar.dart';
import 'package:kemetvision/features/Chat/presentation/widgets/ChatAppBar.dart';
import 'package:kemetvision/features/Chat/presentation/widgets/ChatMessagesList.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  late final ChatCubit _chatCubit;

  @override
  void initState() {
    super.initState();
    _chatCubit = sl<ChatCubit>();
    _messages.add(
      const ChatMessage(
        text:
            "Hello! I'm your Kemet Assistant. I can help you explore Egypt's history, monuments, and heritage. How can I help you today?",
        isUser: false,
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _chatCubit.close();
    super.dispose();
  }

  // Unified send handler — covers both text-only and image+text messages
  void _onSend(String msg, XFile? image) {
    if (msg.trim().isEmpty && image == null) return;

    setState(() {
      _messages.add(ChatMessage(
        text: msg,
        isUser: true,
        timestamp: _currentTime(),
        imagePath: image?.path,
      ));
      _messages.add(const ChatMessage(text: '', isUser: false, isTyping: true));
    });
    _scrollToBottom();

    if (image != null) {
      _chatCubit.sendImageMessage(image.path, msg);
    } else {
      _chatCubit.sendMessage(msg);
    }
  }

  String _currentTime() {
    final now = DateTime.now();
    final hour =
        now.hour > 12 ? now.hour - 12 : now.hour == 0 ? 12 : now.hour;
    final min = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$min $period';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _removeTypingIndicator() {
    setState(() {
      _messages.removeWhere((msg) => msg.isTyping);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _chatCubit,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF1E9D2),
              Color(0xFFDCC88F),
              Color(0xFFDCC88F),
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: const ChatAppBar(),
          body: BlocListener<ChatCubit, ChatState>(
          listener: (context, state) {
            if (state is ChatSuccess) {
              _removeTypingIndicator();
              setState(() {
                _messages.add(
                  ChatMessage(text: state.response, isUser: false),
                );
              });
              _scrollToBottom();
            } else if (state is ChatError) {
              _removeTypingIndicator();
              setState(() {
                _messages.add(
                  ChatMessage(
                      text: 'Error: ${state.message}', isUser: false),
                );
              });
              _scrollToBottom();
            }
          },
          child: Column(
            children: [
              // Thin gold separator
              Container(
                height: 0.5,
                color: const Color(0xFFD6C99A).withOpacity(0.4),
              ),
              // Messages list
              ChatMessagesList(
                scrollController: _scrollController,
                messages: _messages,
              ),
              // Input bar
              ChatInputBar(onSend: _onSend),
            ],
          ),
        ),
      ),
    ));
  
  }
}
