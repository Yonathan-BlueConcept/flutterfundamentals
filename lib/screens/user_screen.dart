import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../widgets/user_card.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: RefreshIndicator(
        onRefresh: () => userProvider.loadUsers(),
        child: Builder(
          builder: (context) {
            if (userProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (userProvider.error != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Error Occured",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(userProvider.error!),
                  ],
                ),
              );
            } else {
              return ListView.builder(
                itemCount: userProvider.users.length,
                itemBuilder: (_, index) =>
                    UserCard(user: userProvider.users[index]),
              );
            }
          },
        ),
      ),
    );
  }
}
