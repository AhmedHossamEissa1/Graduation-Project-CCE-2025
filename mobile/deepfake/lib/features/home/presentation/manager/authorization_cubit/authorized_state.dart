part of 'authorized_cubit.dart';

@immutable
sealed class AuthorizedState {}

final class AuthorizedInitial extends AuthorizedState {}

final class AuthorizedLoading extends AuthorizedState {}

final class Authorized extends AuthorizedState {
  final String? targetRoute;
  final UserEntity userData;
  Authorized({this.targetRoute,required this.userData});
}

final class NotAuthorized extends AuthorizedState {}
