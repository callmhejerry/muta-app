import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/features/chats/bloc/chat_list_search_bloc/chat_list_search_bloc.dart';
import 'package:muta_app/features/chats/bloc/chat_list_search_bloc/chat_list_search_bloc_event.dart';
import '../../bloc/chat_list_search_bloc/chat_list_search_bloc_state.dart';
import '../widgets/chat_list_tile.dart';

class ChatSearchScreen extends StatelessWidget {
  const ChatSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchbloc = context.read<ChatListSearchBloc>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  spacing: 8,
                  children: [
                    IconButton(
                      visualDensity: VisualDensity.compact,

                      onPressed: () {
                        context.pop();
                      },
                      icon: Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: TextField(
                        onChanged: (value) {
                          if (value.trim().isEmpty) return;
                          searchbloc.add(
                            ChatListSearchBlocEventSearchFor(query: value),
                          );
                        },
                        decoration: searchInputDecoration(
                          hintText: "search chat",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(16),
              Expanded(
                child: BlocBuilder<ChatListSearchBloc, ChatListSearchBlocState>(
                  builder: (context, state) {
                    final chats =
                        state.searchResult.toList()..sort((a, b) {
                          final aTime =
                              a.latestMessageCreatedAt ??
                              DateTime.fromMillisecondsSinceEpoch(0);
                          final bTime =
                              b.latestMessageCreatedAt ??
                              DateTime.fromMillisecondsSinceEpoch(0);
                          return bTime.compareTo(aTime);
                        });
                    if (chats.isEmpty) {
                      return Center(child: Text("No results"));
                    }
                    return ListView.separated(
                      itemBuilder: (context, index) {
                        final chat = chats[index];
                        return ChatListTile(chat: chat);
                      },
                      separatorBuilder: (context, index) => Gap(10),
                      itemCount: state.searchResult.length,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
