
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:testing/Components/drawer.dart';
import 'package:testing/Components/user_tile.dart';
import 'package:testing/pages/chat_page.dart';
import 'package:testing/services/chat/chat_service.dart';

import '../Components/search_bar.dart';


class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final ChatService _chatService = ChatService();
  final user = FirebaseAuth.instance.currentUser;
  String searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {

  return Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.grey[700],
      elevation: 0,
      title: Padding(
        padding: const EdgeInsets.only(left: 100),
        child: Text("Home",
          style: TextStyle(fontSize: 20),
        ),
      ),
    ),
    drawer: MyDrawer(),
    body: Column(
      children: [
        UserSearchBar(
          controller: _searchController,
          onChanged: (value) {
            setState(() {
              searchQuery = value.toLowerCase();
            });
          },
        ),
        Expanded(
          child: _buildUserList(),
        ),
      ],
    ),
  );
  }

  Widget _buildUserList() {
    return StreamBuilder(stream: _chatService.getUsersStream() ,
        builder: (context, snapshot) {
          // error
          if (snapshot.hasError){
            return Text(("error"));
          }
          if (snapshot.connectionState == ConnectionState.waiting){
            return Text("Loading..");
          }
          // Filter users based on search query
          final users = snapshot.data!
              .where((userData) =>
          userData["email"] != user!.email && // exclude current user
              ("${userData['firstName']} ${userData['lastName']}")
                  .toLowerCase()
                  .contains(searchQuery))
              .toList();
          if (users.isEmpty) {
            return const Center(child: Text("No friends found"));
          }
          return ListView(
            children: users.map<Widget>((userData) => _buildUserListItem(userData,context)).toList(),
          );
        },
    );
  }

  // build individual list tile for user
  Widget _buildUserListItem(Map<String,dynamic> userData ,BuildContext context ) {
      // display all users except current user
    if (userData["email"] != user!.email){
      return UserTile(text: "${userData['firstName']} ${userData['lastName']}",
        onTap: () {
          // tapped on a user = go to chat page
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => ChatPage(receiverEmail: userData["email"], receiverID: userData["uid"]),));
        },
      );
    }else{
     return  Container();
    }
  }
}
