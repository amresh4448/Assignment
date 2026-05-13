import 'package:assignment/app/features/users/model/user_model.dart';
import 'package:equatable/equatable.dart';

class UserState extends Equatable {
  final bool isLoading;
  final bool isPaginationLoading;
  final List<UserModel> users;
  final String error;
  final bool hasReachedMax;

  const UserState({
    this.isLoading = false,
    this.isPaginationLoading = false,
    this.users = const [],
    this.error = '',
    this.hasReachedMax = false,
  });

  UserState copyWith({
    bool? isLoading,
    bool? isPaginationLoading,
    List<UserModel>? users,
    String? error,
    bool? hasReachedMax,
  }) {
    return UserState(
      isLoading: isLoading ?? this.isLoading,
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
      users: users ?? this.users,
      error: error ?? this.error,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object> get props => [
        isLoading,
        isPaginationLoading,
        users,
        error,
        hasReachedMax,
      ];
}
