sealed class ChatListSearchBlocEvent {}

class ChatListSearchBlocEventSearchFor extends ChatListSearchBlocEvent {
  final String query;
  ChatListSearchBlocEventSearchFor({required this.query});
}
