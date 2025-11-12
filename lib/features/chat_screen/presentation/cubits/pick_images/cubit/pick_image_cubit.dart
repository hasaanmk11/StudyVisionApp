import 'dart:io';
import 'package:app/core/firebase/get_current_user_name.dart';
import 'package:app/core/firebase/get_user_image.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/data/services/cloudinary_service.dart';
import 'package:app/features/chat_screen/presentation/bloc/user_chat_bloc/bloc/user_chat_bloc_bloc.dart';
import 'package:app/features/chat_screen/presentation/cubits/pick_images/cubit/pick_image_state.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class PickImageCubit extends Cubit<PickImageState> {
  PickImageCubit() : super(PickImageInitial());

  File? selectedImage;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
      emit(PickImagePreview(selectedImage!));
    }
  }

  Future<void> sendSelectedImage(
      String currentUserId, String receiverId, BuildContext context) async {
    if (selectedImage == null) return;
    emit(PickImageLoading());

    try {
      final url = await CloudinaryService().uploadImage(selectedImage!);
      final name = await GetCurrentUserName.getUserName();

      // 🧠 Fix: safely get image
      final userImage = await GetCurrentUserImage.getUserImage();
      final safeImage = userImage?.isNotEmpty == true
          ? userImage!
          : "https://via.placeholder.com/150"; // fallback avatar

      if (url != null && name != null) {
        final newMessage = UserMessageModel(
          docId: '',
          message: url,
          time: DateTime.now(),
          like: 0,
          senderId: currentUserId,
          name: name,
          receiverId: receiverId,
          image: safeImage,
          isRead: false,
        );

        context
            .read<UserChatBlocBloc>()
            .add(UserChatBlocEvent(receiverId, newMessage));

        selectedImage = null;
        emit(PickImageSuccess());
      } else {
        emit(PickImageError());
      }
    } catch (e) {
      debugPrint("Error sending image: $e");
      emit(PickImageError());
    }
  }
}
