import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/build_hightlighted_text_span.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_search_bloc/forum_search_bloc.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_search_bloc/forum_search_bloc_state.dart';

class ForumSearchScreen extends StatefulWidget {
  final String roomId;
  const ForumSearchScreen({super.key, required this.roomId});

  @override
  State<ForumSearchScreen> createState() => _ForumSearchScreenState();
}

class _ForumSearchScreenState extends State<ForumSearchScreen> {
  late final TextEditingController _searchController;
  late final ForumSearchBloc bloc;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    bloc = context.read<ForumSearchBloc>();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chats')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Gap(21),
            TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                if (value.isEmpty) return;

                bloc.search(roomId: widget.roomId, searchQuery: value);
              },
              decoration: searchInputDecoration(
                hintText: 'Search for something',
                suffixIcon: IconButton(
                  icon: Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                  },
                ),
              ),
            ),
            Gap(15),
            Expanded(
              child: BlocBuilder<ForumSearchBloc, ForumSearchBlocState>(
                builder: (context, state) {
                  if (state.stateStatus == StateStatus.loading) {
                    return Center(
                      child: SpinKitFadingCircle(
                        size: 25,
                        color: AppColors.primaryColor,
                      ),
                    );
                  }

                  if (state.stateStatus == StateStatus.success &&
                      state.searchResult != null) {
                    return Column(
                      spacing: 15,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Search Results for ",
                                style: AppText.smallText,
                              ),
                              TextSpan(
                                text: "'${_searchController.text}'",
                                style: AppText.smallText.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.separated(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            separatorBuilder: (context, index) => Gap(15),
                            itemCount: state.searchResult!.length,
                            itemBuilder: (context, index) {
                              final result = state.searchResult![index];
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 2,
                                children: [
                                  Text(
                                    "${result.sender}: ",
                                    style: AppText.smallText.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  Text.rich(
                                    buildHighlightedSpan(
                                      result.content,
                                      highlight: _searchController.text.trim(),
                                      style: AppText.smallText.copyWith(
                                        decoration: TextDecoration.underline,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.neutrals,
                                      ),
                                      highlightStyle: AppText.smallText
                                          .copyWith(
                                            decoration:
                                                TextDecoration.underline,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.neutrals,
                                          ),
                                      caseSensitive: false,
                                      wholeWord: true,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  }

                  if (state.stateStatus == StateStatus.empty) {
                    return Center(
                      child: Column(
                        spacing: 16,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("No results", style: AppText.bodyBase),
                          Text(
                            'Try searching for something else ...',
                            textAlign: TextAlign.center,
                            style: AppText.smallText.copyWith(
                              color: AppColors.neutrals,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state.stateStatus == StateStatus.error) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Something went wrong please try again",
                          textAlign: TextAlign.center,
                        ),
                        FilledButton(
                          onPressed: () {
                            if (_searchController.text.trim().isNotEmpty) {
                              bloc.search(
                                roomId: widget.roomId,
                                searchQuery: _searchController.text,
                              );
                            }
                          },
                          child: Text("Try again"),
                        ),
                      ],
                    );
                  }

                  return SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
