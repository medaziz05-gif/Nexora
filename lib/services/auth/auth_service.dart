import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  // sign in
  Future<UserCredential> signInWithEmailPassword(String email, password) async{
  try {
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email,password: password);
    return userCredential;
  } on FirebaseAuthException catch (e) {
    throw Exception(e.code) ;
    }
  }
  //sign up
  Future<UserCredential> signUpWithEmailPassword(String email,String password, String fn , String ln ) async{
    try {
      //create user
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email,password: password);
      //save user info in a separate doc
      _firestore.collection("users").doc(userCredential.user!.uid).set(
        {
          'firstName': fn,
          'lastName': ln,
          'uid': userCredential.user!.uid,
          'email':email,
        }
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code) ;
    }
  }

  // sign out
    Future signOut() async{
    return await _auth.signOut();
    }
}