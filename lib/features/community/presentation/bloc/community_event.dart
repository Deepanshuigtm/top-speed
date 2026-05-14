import 'package:equatable/equatable.dart';

abstract class CommunityEvent extends Equatable {
  const CommunityEvent();

  @override
  List<Object?> get props => [];
}

class FetchCommunityNews extends CommunityEvent {
  final String category;
  const FetchCommunityNews({this.category = 'latest'});

  @override
  List<Object?> get props => [category];
}

class ChangeCommunityTab extends CommunityEvent {
  final int tabIndex;
  const ChangeCommunityTab(this.tabIndex);

  @override
  List<Object?> get props => [tabIndex];
}
