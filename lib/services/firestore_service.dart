import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  Future<void> saveInsight({

    required String input,
    required String result,

  }) async {

    final user =
    _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection("users")
        .doc(user.uid)
        .collection("insights")
        .add({

      "input": input,
      "result": result,

      "createdAt":
      Timestamp.now(),
    });
  }

  Future<void> savePracticeScore(
      int score) async {

    final user =
    _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection("users")
        .doc(user.uid)

        .set({

      "practiceScore": score,

    }, SetOptions(
      merge: true,
    ));
  }

  Future<void> deleteInsight(
    String docId) async {

  final user =
  _auth.currentUser;

  if (user == null) return;

  await _firestore
      .collection("users")
      .doc(user.uid)
      .collection("insights")
      .doc(docId)
      .delete();
  }
  Future<void> addXP(
      int amount) async {

    final user =
    _auth.currentUser;

    if (user == null) return;

    final docRef =
    _firestore
        .collection("users")
        .doc(user.uid);

    final snapshot =
    await docRef.get();

    int currentXP = 0;

    if (snapshot.exists &&
        snapshot.data() != null) {

      currentXP =
          snapshot.data()!["xp"]
          ?? 0;
    }

    await docRef.set({

      "xp":
      currentXP + amount,

    }, SetOptions(
      merge: true,
    ));
  }
  Future<void> updateXP(
    int amount,
  ) async {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    if (user == null) return;

    final docRef =
        _firestore
            .collection("users")
            .doc(user.uid);

    final snapshot =
        await docRef.get();

    int currentXP = 0;

    if (snapshot.exists) {

      currentXP =
          snapshot.data()?["xp"] ?? 0;
    }

    await docRef.set({

      "xp":
      currentXP + amount,

    }, SetOptions(
      merge: true,
    ));
  }
}