import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirebaseAuthServices 
{
  static final _auth = FirebaseAuth.instance;
  Future<UserCredential?> signUpWithEmailAndPassword(String email, String password) async
  {
    try
    {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return credential;
    }
    on FirebaseAuthException catch(e)
    {
      debugPrint("Sign up failed: ${e.message}");
      return null;
    }
    catch (e)
    {
      debugPrint("Unexpected Error during Sign Up");
      return null;
    }
  }
  Future<UserCredential?> signInWithEmailAndPassword(String email, String password) async
  {
    try
    {
      UserCredential credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return credential;
    }
    on FirebaseAuthException catch(e)
    {
      debugPrint("Sign in failed: ${e.message}");
      return null;
    }
    catch(e)
    { 
      debugPrint("Unexpected Error during Sign in");
      return null;
    }
  }

  Future<void> signOut() async
  {
    await _auth.signOut();
  }

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}