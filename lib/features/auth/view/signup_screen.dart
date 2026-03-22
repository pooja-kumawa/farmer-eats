import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'login_screen.dart';

// ─────────────────────────────────────────
// SHARED CONSTANTS
// ─────────────────────────────────────────
const _primary = Color(0xFFDB6B5C);
const _yellow = Color(0xFFF5A623); // ✅ Yellow for selected business hours
const _bg = Color(0xFFF7F3F2);

InputDecoration _fieldDecor(String hint, IconData icon) => InputDecoration(
  hintText: hint,
  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
  prefixIcon: Icon(icon, color: Colors.black54, size: 20), // ✅ Black icons
  filled: true,
  fillColor: Colors.grey[200],
  isDense: true,
  contentPadding:
  const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide.none,
  ),
);

Widget _stepText(String step, String title) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(step, style: const TextStyle(color: Colors.grey, fontSize: 13)),
    const SizedBox(height: 4),
    Text(title,
        style:
        const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
  ],
);

// ✅ Back arrow + button pinned to bottom via bottomNavigationBar
Widget _bottomBar({
  required VoidCallback? onBack,
  required VoidCallback onNext,
  required String nextLabel,
  required bool loading,
}) {
  return Container(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
    color: _bg,
    child: Row(
      children: [
        if (onBack != null) ...[
          GestureDetector(
            onTap: onBack,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Icon(Icons.arrow_back,
                  color: Colors.black, size: 20),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40)),
            ),
            onPressed: loading ? null : onNext,
            child: loading
                ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2))
                : Text(nextLabel,
                style:
                const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    ),
  );
}

// ─────────────────────────────────────────
// SHARED SIGNUP DATA MODEL
// ─────────────────────────────────────────
class SignupData {
  String fullName = '';
  String email = '';
  String phone = '';
  String password = '';
  String businessName = '';
  String informalName = '';
  String address = '';
  String city = '';
  String state = '';
  String zipCode = '';
  String registrationProof = '';
  Map<String, List<String>> businessHours = {
    'mon': [], 'tue': [], 'wed': [],
    'thu': [], 'fri': [], 'sat': [], 'sun': []
  };
}

// ─────────────────────────────────────────
// SCREEN 1 — Welcome / Basic Info
// ─────────────────────────────────────────
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _rePass = TextEditingController();
  final SignupData _data = SignupData();

  void _next() {
    if (_fullName.text.isEmpty ||
        _email.text.isEmpty ||
        _phone.text.isEmpty ||
        _pass.text.isEmpty ||
        _rePass.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Fill all fields")));
      return;
    }
    if (_pass.text != _rePass.text) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Passwords do not match")));
      return;
    }
    _data.fullName = _fullName.text.trim();
    _data.email = _email.text.trim();
    _data.phone = _phone.text.trim();
    _data.password = _pass.text;
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => SignupFarmInfoScreen(data: _data)));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: _bg,
      // ✅ Login on left, Continue on right — pinned at bottom
      bottomNavigationBar: Container(
        color: _bg,
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                    (r) => false,
              ),
              child: const Text(
                "Login",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            SizedBox(
              width: size.width * 0.52,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40)),
                ),
                onPressed: _next,
                child: const Text("Continue",
                    style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(size.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("FarmerEats", style: TextStyle(fontSize: 16)),
              SizedBox(height: size.height * 0.04),
              _stepText("Signup 1 of 4", "Welcome!"),
              SizedBox(height: size.height * 0.03),

              // ✅ Social buttons — pill/ellipse shape, asset images, one line
              Row(
                children: [
                  _socialPill("assets/google.png"),
                  const SizedBox(width: 10),
                  _socialPill("assets/apple.png"),
                  const SizedBox(width: 10),
                  _socialPill("assets/facebook.png"),
                ],
              ),

              const SizedBox(height: 12),
              const Center(
                  child: Text("or signup with",
                      style: TextStyle(color: Colors.grey, fontSize: 13))),
              SizedBox(height: size.height * 0.025),

              TextField(
                  controller: _fullName,
                  decoration:
                  _fieldDecor("Full Name", Icons.person_outline)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration:
                  _fieldDecor("Email Address", Icons.alternate_email)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration:
                  _fieldDecor("Phone Number", Icons.phone_outlined)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _pass,
                  obscureText: true,
                  decoration:
                  _fieldDecor("Password", Icons.lock_outline)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _rePass,
                  obscureText: true,
                  decoration:
                  _fieldDecor("Re-enter Password", Icons.lock_outline)),
              SizedBox(height: size.height * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Pill/ellipse shaped social button with asset image
  Widget _socialPill(String assetPath) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Container(
          height: 46,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(40), // ✅ pill shape
          ),
          child: Center(
            child: Image.asset(assetPath, width: 22, height: 22),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// SCREEN 2 — Farm Info
// ─────────────────────────────────────────
class SignupFarmInfoScreen extends StatefulWidget {
  final SignupData data;
  const SignupFarmInfoScreen({super.key, required this.data});

  @override
  State<SignupFarmInfoScreen> createState() => _SignupFarmInfoScreenState();
}

class _SignupFarmInfoScreenState extends State<SignupFarmInfoScreen> {
  final _businessName = TextEditingController();
  final _informalName = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _zip = TextEditingController();
  String _selectedState = 'New York';

  final List<String> _states = [
    'Alabama', 'Alaska', 'Arizona', 'Arkansas', 'California', 'Colorado',
    'Connecticut', 'Delaware', 'Florida', 'Georgia', 'Hawaii', 'Idaho',
    'Illinois', 'Indiana', 'Iowa', 'Kansas', 'Kentucky', 'Louisiana',
    'Maine', 'Maryland', 'Massachusetts', 'Michigan', 'Minnesota',
    'Mississippi', 'Missouri', 'Montana', 'Nebraska', 'Nevada',
    'New Hampshire', 'New Jersey', 'New Mexico', 'New York',
    'North Carolina', 'North Dakota', 'Ohio', 'Oklahoma', 'Oregon',
    'Pennsylvania', 'Rhode Island', 'South Carolina', 'South Dakota',
    'Tennessee', 'Texas', 'Utah', 'Vermont', 'Virginia', 'Washington',
    'West Virginia', 'Wisconsin', 'Wyoming'
  ];

  void _next() {
    if (_businessName.text.isEmpty ||
        _informalName.text.isEmpty ||
        _address.text.isEmpty ||
        _city.text.isEmpty ||
        _zip.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Fill all fields")));
      return;
    }
    widget.data.businessName = _businessName.text.trim();
    widget.data.informalName = _informalName.text.trim();
    widget.data.address = _address.text.trim();
    widget.data.city = _city.text.trim();
    widget.data.state = _selectedState;
    widget.data.zipCode = _zip.text.trim();
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => SignupVerificationScreen(
                data: widget.data,
                stepLabel: "Signup 3 of 4",
                isFirst: true)));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: _bg,
      bottomNavigationBar: _bottomBar(
        onBack: () => Navigator.pop(context),
        onNext: _next,
        nextLabel: "Continue",
        loading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(size.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("FarmerEats", style: TextStyle(fontSize: 16)),
              SizedBox(height: size.height * 0.04),
              _stepText("Signup 2 of 4", "Farm Info"),
              SizedBox(height: size.height * 0.03),

              TextField(
                  controller: _businessName,
                  decoration: _fieldDecor(
                      "Business Name", Icons.local_offer_outlined)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _informalName,
                  decoration:
                  _fieldDecor("Informal Name", Icons.sentiment_satisfied)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _address,
                  decoration:
                  _fieldDecor("Street Address", Icons.home_outlined)),
              SizedBox(height: size.height * 0.015),
              TextField(
                  controller: _city,
                  decoration:
                  _fieldDecor("City", Icons.location_on_outlined)),
              SizedBox(height: size.height * 0.015),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedState,
                          isExpanded: true,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 14),
                          items: _states
                              .map((s) => DropdownMenuItem(
                              value: s, child: Text(s)))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _selectedState = v!),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _zip,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Enter Zipcode",
                        hintStyle: const TextStyle(
                            color: Colors.grey, fontSize: 14),
                        filled: true,
                        fillColor: Colors.grey[200],
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// SCREEN 3 & 5 — Verification (Upload Proof)
// ─────────────────────────────────────────
class SignupVerificationScreen extends StatefulWidget {
  final SignupData data;
  final String stepLabel;
  final bool isFirst;

  const SignupVerificationScreen({
    super.key,
    required this.data,
    required this.stepLabel,
    required this.isFirst,
  });

  @override
  State<SignupVerificationScreen> createState() =>
      _SignupVerificationScreenState();
}

class _SignupVerificationScreenState
    extends State<SignupVerificationScreen> {
  String? _fileName;

  void _pickFile() {
    setState(() {
      _fileName = "usda_registration.pdf";
      widget.data.registrationProof = _fileName!;
    });
  }

  void _next() {
    if (widget.data.registrationProof.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Please attach proof of registration")));
      return;
    }
    if (widget.isFirst) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) =>
                  SignupBusinessHoursScreen(data: widget.data)));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) =>
                  SignupConfirmationScreen(data: widget.data)));
    }
  }



  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔥 BOTTOM BAR (like image)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back, size: 28),
            ),
            const Spacer(),
            SizedBox(
              width: 160,
              height: 48,
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDB6B5C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  widget.isFirst ? "Continue" : "Submit",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("FarmerEats",
                  style: TextStyle(fontSize: 16, color: Colors.black)),

              SizedBox(height: size.height * 0.04),

              /// STEP TEXT
              Text(
                widget.stepLabel,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),

              const SizedBox(height: 6),

              /// TITLE
              const Text(
                "Verification",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: size.height * 0.02),

              /// DESCRIPTION
              const Text(
                "Attached proof of Department of Agriculture registrations i.e. Florida Fresh, USDA Approved, USDA Organic.",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),

              SizedBox(height: size.height * 0.05),

              /// 🔥 UPLOAD BOX (MATCH IMAGE)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(

                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Attach proof of registration",

                    ),

                    /// CAMERA BUTTON (ORANGE CIRCLE)
                    GestureDetector(
                      onTap: _pickFile,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Color(0xFFDB6B5C),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }}
// ─────────────────────────────────────────
// SCREEN 4 — Business Hours
// ─────────────────────────────────────────
class SignupBusinessHoursScreen extends StatefulWidget {
  final SignupData data;
  const SignupBusinessHoursScreen({super.key, required this.data});

  @override
  State<SignupBusinessHoursScreen> createState() =>
      _SignupBusinessHoursScreenState();
}

class _SignupBusinessHoursScreenState
    extends State<SignupBusinessHoursScreen> {
  final List<String> _days = ['M', 'T', 'W', 'Th', 'F', 'S', 'Su'];
  final List<String> _dayKeys = [
    'mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'
  ];
  int _selectedDayIndex = 0;

  final List<String> _slots = [
    '8:00am - 10:00am',
    '10:00am - 1:00pm',
    '1:00pm - 4:00pm',
    '4:00pm - 7:00pm',
    '7:00pm - 10:00pm',
  ];

  void _toggleSlot(String slot) {
    final key = _dayKeys[_selectedDayIndex];
    setState(() {
      if (widget.data.businessHours[key]!.contains(slot)) {
        widget.data.businessHours[key]!.remove(slot);
      } else {
        widget.data.businessHours[key]!.add(slot);
      }
    });
  }

  void _next() {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => SignupVerificationScreen(
                data: widget.data,
                stepLabel: "Signup 3 of 4",
                isFirst: false)));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final currentKey = _dayKeys[_selectedDayIndex];
    final selectedSlots = widget.data.businessHours[currentKey]!;

    return Scaffold(
      backgroundColor: _bg,
      bottomNavigationBar: _bottomBar(
        onBack: () => Navigator.pop(context),
        onNext: _next,
        nextLabel: "Signup",
        loading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("FarmerEats", style: TextStyle(fontSize: 16)),
              SizedBox(height: size.height * 0.04),
              _stepText("Signup 4 of 4", "Business Hours"),
              SizedBox(height: size.height * 0.01),
              const Text(
                "Choose the hours your farm is open for pickups.\nThis will allow customers to order deliveries.",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              SizedBox(height: size.height * 0.03),

              // Day selector
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_days.length, (i) {
                  final selected = i == _selectedDayIndex;
                  return GestureDetector(
                    onTap: () =>
                        setState(() => _selectedDayIndex = i),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: selected ? _primary : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          _days[i],
                          style: TextStyle(
                            color: selected
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),

              SizedBox(height: size.height * 0.025),

              // ✅ Time slots — YELLOW when selected
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _slots.map((slot) {
                  final active = selectedSlots.contains(slot);
                  return GestureDetector(
                    onTap: () => _toggleSlot(slot),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: active ? _yellow : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        slot,
                        style: TextStyle(
                          color:
                          active ? Colors.white : Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// SCREEN 6 — Confirmation + API Call
// ─────────────────────────────────────────
class SignupConfirmationScreen extends StatelessWidget {
  final SignupData data;
  const SignupConfirmationScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.06),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthError) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.error)));
              }
              if (state is AuthSuccess) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                      (route) => false,
                );
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("FarmerEats", style: TextStyle(fontSize: 16)),
                  const Spacer(),
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check,
                              color: Colors.green, size: 52),
                        ),
                        SizedBox(height: size.height * 0.03),
                        const Text(
                          "You're all done!",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: size.height * 0.015),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            "Hang tight! We are currently reviewing your account and will follow-up with you in 2–3 business days. In the meantime, you can setup your Inventory.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.grey, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.02),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40)),
                      ),
                      onPressed: state is AuthLoading
                          ? null
                          : () {
                        context.read<AuthBloc>().add(SignupEvent(
                          fullName: data.fullName,
                          email: data.email,
                          phone: data.phone,
                          password: data.password,
                          businessName: data.businessName,
                          informalName: data.informalName,
                          address: data.address,
                          city: data.city,
                          state: data.state,
                          zipCode: data.zipCode,
                          registrationProof:
                          data.registrationProof,
                          businessHours: data.businessHours,
                        ));
                      },
                      child: state is AuthLoading
                          ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                          : const Text("Got it!",
                          style: TextStyle(
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}