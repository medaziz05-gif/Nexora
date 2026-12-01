import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:testing/Components/chat_bubble.dart';
import 'package:testing/services/chat/chat_service.dart';


class ChatPage extends StatefulWidget{
  final String receiverEmail;
  final String receiverID;
  const ChatPage({super.key, required this.receiverEmail, required this.receiverID
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messageController = TextEditingController();
  final ChatService _chatService = ChatService();
  final user = FirebaseAuth.instance.currentUser;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  // scroll controller
  final ScrollController _scrollController = ScrollController();

  void scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0.0);
    }
  }

  //send message
  void sendMessage () async {
    if (_messageController.text.isNotEmpty){
      await _chatService.sendMessage(widget.receiverID, _messageController.text);
      //clear text controller
      _messageController.clear();
    }
    scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: StreamBuilder<String>(
        stream: _chatService.getUserFullName(widget.receiverID),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Text("");
          }
          return Text(
            snapshot.data!,
            style: const TextStyle(fontWeight: FontWeight.w600),
          );
        },
      ),
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.grey[700],
      elevation: 0,
    ),


    body:  Column(
      children: [
        // display all messages
        Expanded(child: _buildMessageList(),
        ),
        //user input
        _buildUserInput(),
      ],
    ),
  );
  }

  //build message list
  Widget _buildMessageList(){
    String senderID = user!.uid ;
    return StreamBuilder(stream: _chatService.getMessages(widget.receiverID, senderID),
        builder: (context, snapshot) {
          //errors
          if(snapshot.hasError){
            return Text("error");
          }
          //loading
          if (snapshot.connectionState == ConnectionState.waiting){
            return Text ("Loading..");
          }
          //return list view
          return ListView(
            controller: _scrollController,
            reverse: true,
            children: snapshot.data!.docs.reversed.map((doc) => _buildMessageItem(doc)).toList(),
          );
        },
    );
  }

  //build message item
Widget _buildMessageItem(DocumentSnapshot doc){
    Map <String,dynamic> data = doc.data() as Map <String,dynamic>;
    // is current user
      bool isCurrentUser = data['senderID'] == user!.uid;

    // convert Firestore timestamp -> DateTime
    Timestamp timestamp = data['timestamp'];

    DateTime dateTime = timestamp.toDate();

    String formattedTime = formatTimestamp(dateTime);


    // align message to the right if sender is the current user , otherwise left
    var alignment = isCurrentUser ? Alignment.centerRight : Alignment.centerLeft ;
    return Container(
      alignment: alignment,
        child: Column(
          crossAxisAlignment: isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start ,
          children: [
            GestureDetector(
              onLongPress: isCurrentUser ? () => _showDeleteDialog(doc.id) : null,
              child: ChatBubble(
                messgage: data["message"],
                isCurrentUser: isCurrentUser,
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 2.5 , horizontal: 25),
              child: Text(
                formattedTime,
                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              ),
            )
          ],
        ),
    );
}
  void _showDeleteDialog(String messageId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Message"),
        content: Text("Are you sure you want to delete this message?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              _chatService.deleteMessage(user!.uid,widget.receiverID, messageId);
              Navigator.pop(context);
            },
            child: Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  String formatTimestamp(DateTime dateTime) {
    String date =
        "${dateTime.day.toString().padLeft(2, '0')}/"
        "${dateTime.month.toString().padLeft(2, '0')}/"
        "${dateTime.year}";

    String time =
        "${dateTime.hour.toString().padLeft(2, '0')}:"
        "${dateTime.minute.toString().padLeft(2, '0')}";

    return "$date $time";
  }

// build message input
Widget _buildUserInput(){
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Row(
        children: [
          //text field should take up most of the space
          Expanded(child:  Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    hintText: "Message..",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
          ),
          ),
          // send button
          Container(
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
              margin: EdgeInsets.only(right:  25) ,
              child: IconButton(onPressed: sendMessage,
                icon: Icon(Icons.arrow_upward), color: Colors.white,))
        ],
      ),
    );
}
}
