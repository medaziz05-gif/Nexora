import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:testing/models/message.dart';

class ChatService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // get each user
  Stream<List<Map<String,dynamic>>> getUsersStream() {
    return _firestore.collection("users").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        // go through each individual user
        final user = doc.data();
        return user;
      }).toList();
    });
  }
  // send message
  Future<void> sendMessage(String receiverID ,String message) async{
    //get current user info
  final String currentUserID = _auth.currentUser!.uid ;
  final String currentUserEmail = _auth.currentUser!.email! ;
  final Timestamp timestamp = Timestamp.now() ;
    // create a new message
  Message newMessage = Message(
      senderId: currentUserID,
      senderEmail: currentUserEmail,
      receiverID: receiverID,
      message: message,
      timestamp: timestamp);

  List<String> ids = [currentUserID,receiverID];
  ids.sort();
  String chatRoomID = ids.join('_');
    // add new message to database
  await _firestore.collection("chat_rooms").doc(chatRoomID).collection("messages").add(newMessage.toMap());
}

  //get messages
  Stream<QuerySnapshot>getMessages(String userID , String otherUserID) {
  // construct a chatroom ID for the two users

  List<String> ids = [userID, otherUserID];
  ids.sort();
  String chatRoomID = ids.join('_');

  return _firestore
      .collection("chat_rooms")
      .doc(chatRoomID)
      .collection("messages")
      .orderBy("timestamp", descending: false)
      .snapshots();
      }

  Future<void> deleteMessage(String currentUserID ,String receiverID , String messageId) async {
    List<String> ids = [currentUserID,receiverID];
    ids.sort();
    String chatRoomID = ids.join('_');
    await FirebaseFirestore.instance
        .collection('chat_rooms')
        .doc(chatRoomID)
        .collection('messages')
        .doc(messageId)
        .delete();
  }

  // get receiver full name as a stream
  Stream<String> getUserFullName(String userID) {
    return _firestore
        .collection("users")
        .doc(userID)
        .snapshots()
        .map((doc) {
      final data = doc.data();
      if (data == null) return "";

      final firstName = data['firstName'] ?? "";
      final lastName = data['lastName'] ?? "";

      return "$firstName $lastName".trim();
    });
  }

}
