import 'package:assignment/app/core/utils/constants.dart';
import 'package:assignment/app/core/widgets/cpi.dart';
import 'package:assignment/app/core/widgets/empty_widget.dart';
import 'package:assignment/app/core/widgets/error.dart';
import 'package:assignment/app/features/users/cubit/user_cubit.dart';
import 'package:assignment/app/features/users/cubit/user_state.dart';
import 'package:assignment/app/features/widgets/search_bar_widget.dart';
import 'package:assignment/app/features/widgets/user_card.dart';
import 'package:assignment/app/features/widgets/user_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<UserCubit>().fetchUsers();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent -
              AppConstants.paginationScrollThreshold) {
        context.read<UserCubit>().fetchUsers();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          forceMaterialTransparency: true,
          title: const Text('Users List')),
      body: Center(
        child: BlocBuilder<UserCubit, UserState>(
          builder: (context, state) {
            if (state.isLoading && state.users.isEmpty) {
              return const UserShimmer();
            }

            if (state.error.isNotEmpty && state.users.isEmpty) {
              return CustomErrorWidget(
                message: state.error,
                onRetry: () => context.read<UserCubit>().fetchUsers(),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await context.read<UserCubit>().fetchUsers(isRefresh: true);
              },
              child: Column(
                children: [
                  SearchBarWidget(
                    onChanged: (value) {
                      context.read<UserCubit>().searchUsers(value);
                    },
                  ),
                  Expanded(
                    child: state.users.isEmpty
                        ? const EmptyWidget()
                        : ListView.builder(
                            controller: _scrollController,
                            itemCount:
                                state.users.length +
                                (state.isPaginationLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index >= state.users.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(
                                    AppConstants.paddingMedium,
                                  ),
                                  child: Center(
                                    child: CPI(),
                                  ),
                                );
                              }
                              return UserCard(user: state.users[index]);
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
