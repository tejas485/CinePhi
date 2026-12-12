import 'package:flutter/material.dart';
import '../models/movie_models.dart';
import 'movie_slider_panel.dart';

class ChatTabView extends StatelessWidget {
  final List<ChatMessage> chatMessages;
  final Color themeColor;
  final TextEditingController textController;
  final ScrollController scrollController;
  final VoidCallback onMessageSent;
  final VoidCallback onUIRefresh;

  const ChatTabView({
    Key? key,
    required this.chatMessages,
    required this.themeColor,
    required this.textController,
    required this.scrollController,
    required this.onMessageSent,
    required this.onUIRefresh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: scrollController,
            padding: const EdgeInsets.all(14),
            itemCount: chatMessages.length,
            itemBuilder: (context, index) {
              final msg = chatMessages[index];
              final isUser = msg.sender == "User";
              return Column(
                crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isUser ? themeColor : Colors.grey.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12), topRight: const Radius.circular(12),
                        bottomLeft: Radius.circular(isUser ? 12 : 0), bottomRight: Radius.circular(isUser ? 0 : 12),
                      ),
                    ),
                    child: Text(msg.text, style: TextStyle(color: isUser ? Colors.white : null, fontSize: 14)),
                  ),
                  if (msg.suggestedMovies.isNotEmpty)
                    MovieSliderPanel(movies: msg.suggestedMovies, themeColor: themeColor, onDataRefresh: onUIRefresh),
                ],
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Theme.of(context).cardColor,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: textController,
                  decoration: const InputDecoration(hintText: "Enter keywords (genres, actors, plots)...", border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 12)),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => onMessageSent(),
                ),
              ),
              IconButton(icon: Icon(Icons.send, color: themeColor), onPressed: onMessageSent),
            ],
          ),
        )
      ],
    );
  }
}
