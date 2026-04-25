import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:saas_elite_final/models/user.dart';

class AuthService {
  final firebase_auth.FirebaseAuth _auth = firebase_auth.FirebaseAuth.instance;

  UserModel? _userFromFirebaseUser(firebase_auth.User? user) {
    return user != null ? UserModel.fromFirebaseUser(user) : null;
  }

  Stream<UserModel?> get user {
    return _auth.authStateChanges().map(_userFromFirebaseUser);
  }

  bool isLoggedIn() {
    return _auth.currentUser != null;
  }

  Future<UserModel?> signInWithEmail(String email, String password) async {
    try {
      firebase_auth.UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email, password: password
      );
      return _userFromFirebaseUser(result.user);
    } catch (e) {
      return null;
    }
  }

  Future<UserModel?> registerWithEmail(String email, String password) async {
    try {
      firebase_auth.UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email, password: password
      );
      return _userFromFirebaseUser(result.user);
    } catch (e) {
      return null;
    }
  }

  Future signOut() async {
    try {
      return await _auth.signOut();
    } catch (e) {
      return null;
    }
  }
}
