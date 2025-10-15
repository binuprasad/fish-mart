import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fin_meats/features/auth/data/data_sources/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _auth = FirebaseAuth.instance;
  AuthBloc() : super(AuthInitial()) {
    on<RegisterUserEvent>(_registerUser);
  }
  Future<void> _registerUser(
    RegisterUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    UserCredential? userCred;

    try {
      // 1. Register user in Firebase
      userCred = await _auth.createUserWithEmailAndPassword(
        email: event.email.trim(),
        password: event.password,
      );

      // 2. Save user details in your backend (via AuthService)
      await AuthService().registerUser(
        name: event.name.trim(),
        firebaseUid: userCred.user!.uid,
        phone: event.phone.trim(),
      );
      print('${userCred.user!.uid}--uid from bloc');
      emit(AuthRegisterSuccess(userCred.user!.uid));
    } catch (e) {
      // Cleanup if Firebase user created but backend failed
      if (userCred != null && userCred.user != null) {
        try {
          await userCred.user!.delete();
        } catch (deleteError) {
          print("Could not delete Firebase user: $deleteError");
        }
      }
      emit(AuthError("Registration failed: ${e.toString()}"));
    }
  }
}
