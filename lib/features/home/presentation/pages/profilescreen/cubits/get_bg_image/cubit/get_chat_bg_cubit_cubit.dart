import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'get_chat_bg_cubit_state.dart';

class GetChatBgCubitCubit extends Cubit<GetChatBgCubitState> {
  GetChatBgCubitCubit() : super(GetChatBgInitial());
  Future<void> getChatBackground() async {
    try {
      emit(GetChatBgLoading());
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .get();

      final data = doc.data();
      if (data == null || !data.containsKey('user_chat_screen_gb')) {
        emit(GetChatBgEmpty());
        return;
      }

      final imageUrl = data['user_chat_screen_gb'] as String?;
      if (imageUrl == null || imageUrl.isEmpty) {
        emit(GetChatBgEmpty());
      } else {
        emit(GetChatBgLoaded(imageUrl));
      }
    } catch (e) {
      emit(GetChatBgError(e.toString()));
    }
  }
}
