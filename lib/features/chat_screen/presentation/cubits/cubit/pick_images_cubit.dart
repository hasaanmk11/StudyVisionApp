import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'pick_images_state.dart';

class PickImagesCubit extends Cubit<PickImagesState> {
  PickImagesCubit() : super(PickImagesInitial());
}
