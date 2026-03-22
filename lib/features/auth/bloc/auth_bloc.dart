import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../repo/auth_repo.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepo repo;

  AuthBloc(this.repo) : super(AuthInitial()) {

    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      final res = await repo.login(event.email, event.password);
      if (res['success'] == true) {
        emit(AuthSuccess("Login Success"));
      } else {
        emit(AuthError(res['message']));
      }
    });

    on<ForgotEvent>((event, emit) async {
      emit(AuthLoading());
      final res = await repo.forgot(event.mobile);
      if (res['success'] == true) {
        emit(AuthSuccess("OTP Sent"));
      } else {
        emit(AuthError(res['message']));
      }
    });

    on<OtpEvent>((event, emit) async {
      emit(AuthLoading());
      final res = await repo.verifyOtp(event.otp);
      if (res['success'] == true) {
        emit(AuthSuccess(res['token']));
      } else {
        emit(AuthError(res['message']));
      }
    });

    on<ResetEvent>((event, emit) async {
      emit(AuthLoading());
      final res = await repo.resetPassword(event.token, event.password);
      if (res['success'] == true) {
        emit(AuthSuccess("Password Reset"));
      } else {
        emit(AuthError(res['message']));
      }
    });

    // ✅ NEW — Signup handler
    on<SignupEvent>((event, emit) async {
      emit(AuthLoading());
      final res = await repo.register(
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
        password: event.password,
        businessName: event.businessName,
        informalName: event.informalName,
        address: event.address,
        city: event.city,
        state: event.state,
        zipCode: event.zipCode,
        registrationProof: event.registrationProof,
        businessHours: event.businessHours,
      );
      if (res['success'] == true || res['success'] == "true") {
        emit(AuthSuccess("Registered"));
      } else {
        emit(AuthError(res['message'] ?? "Registration failed"));
      }
    });
  }
}