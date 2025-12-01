import 'package:bloc/bloc.dart';
import 'package:snapchat/src/features/sign_up/cubit/signup_state.dart';
import 'package:snapchat/src/utils/storage_service.dart';

class LoginCubit extends Cubit<SignupState> {
  LoginCubit() : super(SignupInitialState());

  Future<void> login({required String username, required String password}) async {
    try {
      if(username.isNotEmpty && password.isNotEmpty) {
        StorageService.writeData(key: "username", data: username);
        StorageService.writeData(key: "password", data: password);
        emit(SignupSuccessState());
      } else {
        throw Exception();
      }
    } catch(e) {
      emit(SignupErrorState());
    }
  }
}