import 'package:firebase_auth/firebase_auth.dart';
import 'package:healyo/models/user_model.dart';


class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Check if user is logged in on app start
  Stream<UserModel?> get user {
    return _auth.authStateChanges().map((user) {
      if (user != null) {
        return UserModel(id: user.uid, email: user.email!);
      }
      return null;
    });
  }

  // Sign in with email/password
  Future<UserModel?> signIn(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: "test@example.com",
        password: "password123",
      );
      return UserModel(id: result.user!.uid, email: result.user!.email!);
    } catch (e) {
      return null;
    }
  }

  // Sign up with email/password
  Future<UserModel?> signUp(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: "test@example.com",
        password: "password123",
      );
      return UserModel(id: result.user!.uid, email: result.user!.email!);
    } catch (e) {
      return null;
    }
  }
}