// features/auth/repo/auth_repo.dart
import '../../../core/network/api_service.dart';

class AuthRepo {

  Future login(String email, String password) async {
    return await ApiService.post("/user/login", {
      "email": email,
      "password": password,
      "role": "farmer",
      "device_token": "test",
      "type": "email",
      "social_id": "test"
    });
  }

  Future forgot(String mobile) async {
    return await ApiService.post("/user/forgot-password", {
      "mobile": mobile
    });
  }

  Future verifyOtp(String otp) async {
    return await ApiService.post("/user/verify-otp", {
      "otp": otp
    });
  }

  Future resetPassword(String token, String pass) async {
    return await ApiService.post("/user/reset-password", {
      "token": token,
      "password": pass,
      "cpassword": pass
    });
  }

  // ✅ NEW — Register API
  Future register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String businessName,
    required String informalName,
    required String address,
    required String city,
    required String state,
    required String zipCode,
    required String registrationProof,
    required Map<String, List<String>> businessHours,
  }) async {
    return await ApiService.post("/user/register", {
      "full_name": fullName,
      "email": email,
      "phone": phone,
      "password": password,
      "role": "farmer",
      "business_name": businessName,
      "informal_name": informalName,
      "address": address,
      "city": city,
      "state": state,
      "zip_code": int.tryParse(zipCode) ?? 0,
      "registration_proof": registrationProof,
      "business_hours": businessHours,
      "device_token": "test",
      "type": "email",
      "social_id": "test"
    });
  }
}