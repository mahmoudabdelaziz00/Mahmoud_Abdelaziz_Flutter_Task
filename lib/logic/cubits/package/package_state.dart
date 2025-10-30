
import 'package:equatable/equatable.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/models/package_model.dart';

abstract class PackagesState extends Equatable {
  const PackagesState();

  @override
  List<Object> get props => [];
}

class PackagesInitial extends PackagesState {}

class PackagesLoading extends PackagesState {}

class PackagesLoaded extends PackagesState {
  final List<Package> packages;

  const PackagesLoaded(this.packages);

  @override
  List<Object> get props => [packages];
}

class PackagesError extends PackagesState {
  final String message;

  const PackagesError(this.message);

  @override
  List<Object> get props => [message];
}