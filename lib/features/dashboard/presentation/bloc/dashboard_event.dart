part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class DashboardLoadRequested extends DashboardEvent {
  final String addressAlias;

  const DashboardLoadRequested(this.addressAlias);

  @override
  List<Object> get props => [addressAlias];
}

class DashboardRefreshRequested extends DashboardEvent {
  final String addressAlias;

  const DashboardRefreshRequested(this.addressAlias);

  @override
  List<Object> get props => [addressAlias];
}

