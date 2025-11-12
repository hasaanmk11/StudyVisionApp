import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'check_activate_state.dart';

class CheckActivateCubit extends Cubit<CheckActivateState> {
  CheckActivateCubit() : super(CheckActivateInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> fetchUserStatus() async {
    emit(CheckActivateLoading());

    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        emit(CheckActivateError("No user logged in"));
        return;
      }

      final userDoc =
          await _firestore.collection('users').doc(currentUser.uid).get();

      if (!userDoc.exists) {
        emit(CheckActivateError("User document not found"));
        return;
      }

      final data = userDoc.data()!;
      String? status = data['status'];

      if (status == null) {
        await _firestore.collection('users').doc(currentUser.uid).update({
          'status': 'Active',
        });
        status = 'Active';
      }

      if (status == 'Active') {
        emit(UserActive());
      } else {
        emit(UserDeactivated());
      }
    } catch (e) {
      emit(CheckActivateError(e.toString()));
    }
  }

  Future<void> toggleStatus() async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) return;

    final userDoc =
        await _firestore.collection('users').doc(currentUser.uid).get();
    final currentStatus = userDoc['status'] ?? 'Active';

    final newStatus = currentStatus == 'Active' ? 'Inactive' : 'Active';
    await _firestore
        .collection('users')
        .doc(currentUser.uid)
        .update({'status': newStatus});

    if (newStatus == 'Active') {
      emit(UserActive());
    } else {
      emit(UserDeactivated());
    }
  }
}
