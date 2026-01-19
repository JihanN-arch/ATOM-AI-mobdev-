import 'package:flutter/material.dart';

class PromptInput extends StatefulWidget {
  final void Function(String message) onSend;

  @override
  const PromptInput({super.key, required this.onSend});

  @override
  State<PromptInput> createState() => _PromptInputState();
}

class _PromptInputState extends State<PromptInput> {
  late TextEditingController _textController;
  bool _adaTeks = false; // setting awal kosong

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _textController.addListener(() {
      final adaTeks = _textController.text.trim().isNotEmpty;
      if (adaTeks != _adaTeks) {
        setState(() {
          _adaTeks = adaTeks;
        });
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Ask ATOM...",
                hintStyle: TextStyle(color: Colors.white54),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                filled: true,
                fillColor: Color(0xFF232D3F),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 5),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: Material(
              key: ValueKey(_adaTeks),
              color: const Color(0xff232d3f),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  if (_adaTeks) {
                    widget.onSend(_textController.text);
                    _textController.clear();
                  } else {
                    print("voice note");
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Icon(
                    _adaTeks ? Icons.send : Icons.mic,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // Container(
          //   decoration: const BoxDecoration(
          //     shape: BoxShape.circle,
          //     color: Color(0xff232D3F),
          //   ),
          //   child: IconButton(
          //     onPressed: () {
          //       print("Send");
          //     },
          //     icon: const Icon(Icons.send, color: Colors.white),
          //   ),
          // ),
        ],
      ),
    );
  }
}
