import 'package:bloc/bloc.dart';

part 'update_profile_pic_state.dart';

class UpdateProfilePicCubit extends Cubit<UpdateProfilePicState> {
  UpdateProfilePicCubit() : super(UpdateProfilePicInitial());

  onUpdate() => emit(UpdatePic());
}
