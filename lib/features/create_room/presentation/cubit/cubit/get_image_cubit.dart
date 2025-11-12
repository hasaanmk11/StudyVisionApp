import 'dart:convert';
import 'dart:io';

import 'package:app/core/constants/cloudinary_name.dart';
import 'package:app/core/constants/create_rooms_listerns.dart';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

part 'get_image_state.dart';

class GetImageCubit extends Cubit<GetImageState> {
  GetImageCubit() : super(GetImageInitial());
  final ImagePicker _picker = ImagePicker();
  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (pickedFile != null) {
      CreateRoomsListerns.imageNotifier.value = pickedFile.path;
    }
    final file = File(pickedFile!.path);

    final uri = Uri.parse(
        "https://api.cloudinary.com/v1_1/${CloudinaryName.name}/image/upload");

    var request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', file.path));
    request.fields['upload_preset'] = "create_room_images";

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(responseBody);
      CreateRoomsListerns.uploadedImageInCloud.value = data['secure_url'];
    }
  }
}
