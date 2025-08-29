import 'package:equatable/equatable.dart';
import 'package:muta_app/core/enums/sort_order.dart';

abstract class IFeedKind {}

class FeedKey with EquatableMixin {
  final IFeedKind kind;
  final SortOrder sort;
  const FeedKey(this.kind, this.sort);
  @override
  List<Object> get props => [kind, sort];
}
