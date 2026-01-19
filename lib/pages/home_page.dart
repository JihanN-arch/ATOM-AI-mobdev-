import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:project1/service/ai_service.dart';
import 'package:project1/widgets/chat_message_list.dart';
import 'package:project1/widgets/empty_state.dart';
import 'package:project1/widgets/prompt_input.dart';
import "package:project1/models/chat_message.dart";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  final AiService _aiService = AiService();

  bool _isTyping = false;

  Future<void> _handleSend(String text) async {
    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true));
      _isTyping = true;
    });

    _scrollToBottom();

    try {
      final reply = await _aiService.sendMessage(text);

      setState(() {
        _messages.add(ChatMessage(text: reply, isUser: false));
        _isTyping = false;
      });
    } catch (e) {
      setState(() {
        _messages.add(ChatMessage(text: 'Error: AI ga respons', isUser: false));
        _isTyping = false;
      });
    }

    _scrollToBottom();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(FontAwesomeIcons.atom, color: Colors.white, size: 25),
            const SizedBox(width: 6),
            Text(
              "ATOM",
              style: GoogleFonts.alfaSlabOne(color: Colors.white, fontSize: 25),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFF0F0F0F),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Emptystate()
                : Chatmessagelist(
                    messages: _messages,
                    scrollController: _scrollController,
                  ),
          ),
          if (_isTyping)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "ATOM mikir dulu",
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: PromptInput(onSend: _handleSend),
    );
  }
}
