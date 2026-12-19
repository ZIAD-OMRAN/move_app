part of 'home_cubit.dart';

sealed  class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}
class Homeloading extends HomeState {}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});
}

class Homesucsess extends HomeState {
  final List<Moveentity> moveentity;
  const Homesucsess({required this.moveentity});
}
