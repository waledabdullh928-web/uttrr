import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseService {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  static final FirebaseFirestore firestore = FirebaseFirestore.instance;

  static Future<void> init() async {
    await Firebase.initializeApp();
  }

  static Stream<User?> authStateChanges() {
    return auth.authStateChanges();
  }

  static Future<UserCredential> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      throw Exception('Google sign in cancelled');
    }
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    return await auth.signInWithCredential(credential);
  }

  static Future<UserCredential> signInWithEmail(String email, String password) async {
    try {
      return await auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return await auth.createUserWithEmailAndPassword(email: email, password: password);
      }
      rethrow;
    }
  }

  static Future<UserCredential> signInGuest() async {
    return await auth.signInAnonymously();
  }

  static Future<void> signOut() async {
    await auth.signOut();
  }

  static Future<void> saveDevice(String deviceId, Map<String, dynamic> data) async {
    await firestore.collection('devices').doc(deviceId).set(data, SetOptions(merge: true));
  }
}
