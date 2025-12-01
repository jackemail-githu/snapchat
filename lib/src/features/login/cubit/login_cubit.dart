import 'package:bloc/bloc.dart';
import 'package:snapchat/src/features/login/cubit/login_state.dart';
import 'package:snapchat/src/utils/storage_service.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  Future<void> login({required String username, required String password}) async {
    try {
      if(username.isNotEmpty && password.isNotEmpty) {
        StorageService.writeData(key: "username", data: username);
        StorageService.writeData(key: "password", data: password);
        emit(LoginSuccessState());
      } else {
        throw Exception();
      }
    } catch(e) {
      emit(LoginErrorState());
    }
  }
}