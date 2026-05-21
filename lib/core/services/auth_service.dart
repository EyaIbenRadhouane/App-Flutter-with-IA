import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Créer un compte
  Future<User?> registerWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email.trim(), password: password.trim());
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "Erreur d'inscription";
    }
  }

  // Se connecter
  Future<User?> loginWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email.trim(), password: password.trim());
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "Erreur de connexion";
    }
  }

  // Se déconnecter
  Future<void> logout() async {
    await _auth.signOut();
  }
}