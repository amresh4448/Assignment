import 'package:assignment/app/features/users/model/user_model.dart';
import 'package:assignment/app/features/users/repository/user_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository repository;
  UserCubit(this.repository) : super(const UserState());

  int _page = 1;
  String _searchQuery = '';
  final List<UserModel> _allUsers = [];

  Future<void> fetchUsers({bool isRefresh = false}) async {
    if (state.hasReachedMax && !isRefresh) return;

    if (isRefresh) {
      _page = 1;
      _allUsers.clear();
      _searchQuery = '';
    }

    emit(
      state.copyWith(
        isLoading: _page == 1,
        isPaginationLoading: _page > 1,
        error: '',
      ),
    );

    try {
      final users = await repository.fetchUsers(_page);

      if (users.isEmpty) {
        emit(
          state.copyWith(
            hasReachedMax: true,
            isLoading: false,
            isPaginationLoading: false,
          ),
        );
        return;
      }

      _allUsers.addAll(users);
      _page++;

      _applyFilter();

      emit(
        state.copyWith(
          isLoading: false,
          isPaginationLoading: false,
          hasReachedMax: users.length < 10,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          isPaginationLoading: false,
          error: e.toString(),
        ),
      );
    }
  }

  void searchUsers(String query) {
    _searchQuery = query.trim().toLowerCase();
    _applyFilter();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      emit(state.copyWith(users: List<UserModel>.from(_allUsers)));
    } else {
      final filtered = _allUsers.where((user) {
        return user.fullName.toLowerCase().contains(_searchQuery) ||
            user.email.toLowerCase().contains(_searchQuery);
      }).toList();
      emit(state.copyWith(users: filtered));
    }
  }
}
