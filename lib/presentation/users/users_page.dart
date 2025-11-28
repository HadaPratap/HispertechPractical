import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/users/users_bloc.dart';
import '../../bloc/users/users_event.dart';
import '../../bloc/users/users_state.dart';
import '../../bloc/video/video_call_bloc.dart';
import '../../bloc/video/video_call_event.dart';
import '../../core/constants/ui_strings.dart';
import '../../core/utils/app_routes.dart';
import '../widgets/dialogs.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<UsersBloc>().add(LoadUsers());
  }

  void _startCall(int userId, String userName) {
    context.read<VideoCallBloc>().add(JoinMeeting(userId));
    Navigator.of(context).pushNamed(
      AppRoutes.videoCall,
      arguments: {'userName': userName},
    );
  }

  void _joinByCode() {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;
    context.read<VideoCallBloc>().add(JoinMeetingWithCode(code));
    Navigator.of(context).pushNamed(
      AppRoutes.videoCall,
      arguments: {'userName': 'Code: $code'},
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(UiStrings.usersTitle),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: BlocConsumer<UsersBloc, UsersState>(
                listener: (context, state) {
                  if (state is UsersError) {
                    showErrorDialog(context, state.message);
                  }
                },
                builder: (context, state) {
                  if (state is UsersLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is UsersLoaded) {
                    return ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.users.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final user = state.users[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(user.avatar),
                          ),
                          title: Text(user.name),
                          onTap: () => _startCall(user.id, user.name),
                        );
                      },
                    );
                  } else if (state is UsersError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _codeController,
                      decoration: const InputDecoration(
                        labelText: UiStrings.meetingIdHint,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _joinByCode,
                    child: const Text(UiStrings.joinButton),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


