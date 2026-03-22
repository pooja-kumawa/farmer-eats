abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email, password;
  LoginEvent(this.email, this.password);
}

class ForgotEvent extends AuthEvent {
  final String mobile;
  ForgotEvent(this.mobile);
}

class ForgotPasswordEvent extends AuthEvent {
  final String phone;
  ForgotPasswordEvent(this.phone);
}

class OtpEvent extends AuthEvent {
  final String otp;
  OtpEvent(this.otp);
}

class ResetEvent extends AuthEvent {
  final String token, password;
  ResetEvent(this.token, this.password);
}

// ✅ NEW — Signup Event with all required API fields
class SignupEvent extends AuthEvent {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String businessName;
  final String informalName;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String registrationProof; // file path
  final Map<String, List<String>> businessHours;

  SignupEvent({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.businessName,
    required this.informalName,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.registrationProof,
    required this.businessHours,
  });
}