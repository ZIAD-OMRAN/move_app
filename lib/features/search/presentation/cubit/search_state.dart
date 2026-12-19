part of 'search_cubit.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchError extends SearchState {
  final String error;
  const SearchError({required this.error});
}

class SearchSuccess extends SearchState {
  final List<Moveentity> moveentity;
  const SearchSuccess({required this.moveentity});
  @override
  List<Object> get props => [moveentity];
}
