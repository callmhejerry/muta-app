import 'package:equatable/equatable.dart';
import 'package:muta_app/core/enums/state_status.dart';

class Loadable<T> extends Equatable {
  final StateStatus status;
  final T? data;
  final Object? error;
  const Loadable({this.status = StateStatus.initial, this.data, this.error});
  Loadable<T> copy({StateStatus? status, T? data, Object? error}) => Loadable(
    status: status ?? this.status,
    data: data ?? this.data,
    error: error,
  );
  @override
  List<Object?> get props => [status, data, error];
}

class PagingCache<T> extends Equatable {
  final List<T> items;
  final bool hasMore;
  final int nextPage;
  final bool isLoadingMore;
  final StateStatus status; // for first page
  final Object? error;
  const PagingCache({
    this.items = const [],
    this.hasMore = true,
    this.nextPage = 1,
    this.isLoadingMore = false,
    this.status = StateStatus.initial,
    this.error,
  });

  PagingCache<T> copyWith({
    List<T>? items,
    bool? hasMore,
    int? nextPage,
    bool? isLoadingMore,
    StateStatus? status,
    Object? error,
  }) => PagingCache(
    items: items ?? this.items,
    hasMore: hasMore ?? this.hasMore,
    nextPage: nextPage ?? this.nextPage,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    status: status ?? this.status,
    error: error ?? this.error,
  );
  @override
  List<Object?> get props => [
    items,
    hasMore,
    nextPage,
    isLoadingMore,
    status,
    error,
  ];
}
